extends SceneTree
## C8.1a: headless regression test. Run after rebuilding Debug DLL and importing project.
## -- break=1 injects the old zero-push output in the GD test to check failure detection.
const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const GOBLIN: EnemyData = preload("res://resources/enemy/goblin/goblin.tres")
const ARROW: ProjectileWeaponData = preload("res://resources/enemy/archer/archer_weapon.tres")
const DT: float = 1.0 / 60.0
var failures: int = 0


class TargetProbe extends RefCounted:
	var inactive := PackedByteArray()
	func set_targets(_snap, _radius, mask, _gen, _count, _start, _sorted, _origin, _w, _h, _inv, _max_r, _grid, _alive, _player_pos, _player_r, _circle) -> void:
		inactive = mask.duplicate()


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		push_error("C8.1a FAIL: " + message)


func _run() -> void:
	var gd := _exercise(false)
	var native := _exercise(true)
	_check(gd.size() == native.size(), "parity sample sizes")
	if gd.size() == native.size():
		for i in gd.size():
			_check(gd[i] == native[i], "exact GD/C++ vector parity at sample %d" % i)
	if failures == 0:
		print("C8.1a PASS: coincident separation, lifecycle, parity")
	else:
		print("C8.1a: %d failures" % failures)
	quit(0 if failures == 0 else 1)


func _exercise(native: bool) -> PackedVector2Array:
	var world := Node2D.new()
	root.add_child(world)
	var player := PLAYER_SCENE.instantiate() as Player
	player.max_health = 1000000.0
	player.position = Vector2(1000, 1000)
	world.add_child(player)
	player.set_physics_process(false)
	var horde := Horde.new()
	horde.native_core = native
	world.add_child(horde)
	horde.set_physics_process(false)
	var effects := EffectTable.new()
	world.add_child(effects)
	horde._effects = effects
	_check(horde.uses_native_core() == native, "requested core actually active: %s" % native)
	var result := PackedVector2Array()
	var a := horde.spawn(GOBLIN, Vector2.ZERO)
	var b := horde.spawn(GOBLIN, Vector2.ZERO)
	# Two coincident equal-mass enemies, no own movement and no player push.
	horde.set_speed_mult(a, 0.0)
	horde.set_speed_mult(b, 0.0)
	horde._physics_process(DT)
	if not native and "break=1" in OS.get_cmdline_user_args():
		# Simulate the old bug in observed output: checker must reject a zero push.
		horde._sep_vel[a] = Vector2.ZERO
		horde._sep_vel[b] = Vector2.ZERO
	var va: Vector2 = horde._sep_vel[a]
	var vb: Vector2 = horde._sep_vel[b]
	_check(va.is_finite() and vb.is_finite() and va.length_squared() > 0.0 and va == -vb, "coincident pair opposite nonzero push")
	_check(horde.overlaps == 2, "coincident pair counted twice")
	_check(horde.pos[a] != horde.pos[b], "pair moved apart")
	result.append_array(PackedVector2Array([va, vb, horde.pos[a], horde.pos[b]]))
	# Exact coincidence with player, alone (other enemy already logically removed).
	horde.remove(b)
	horde.pos[a] = player.global_position
	horde._physics_process(DT)
	_check(horde._sep_vel[a].is_finite() and horde._sep_vel[a] != Vector2.ZERO, "coincident player push")
	_check(horde._sep_vel[b] == Vector2.ZERO and horde.overlaps == 0, "removed row has no separation")
	result.append(horde._sep_vel[a])
	# A stack of 10 enemies must disperse, and all 90 ordered pairs must count.
	horde.remove(a)
	var rows := PackedInt32Array()
	for i in 10:
		var t := horde.spawn(GOBLIN, Vector2.ZERO)
		horde.set_speed_mult(t, 0.0)
		rows.append(t)
	horde._physics_process(DT)
	_check(horde.overlaps == 90, "10 coincident enemies: 90 ordered pairs")
	var distinct := {}
	for t in rows:
		distinct[horde.pos[t]] = true
		_check(horde.pos[t].is_finite(), "finite stack position")
		result.append(horde.pos[t])
	_check(distinct.size() > 1, "10-enemy stack disperses")
	for t in rows:
		horde.remove(t)
	# Unavailable rows still exist until deferred retirement; no hit, effect, push or contact.
	var removed := horde.spawn(GOBLIN, player.global_position)
	var live := horde.spawn(GOBLIN, player.global_position + Vector2(300, 0))
	var initial_hp := horde.health(removed)
	var player_hp := player.current_health
	var revision := horde.target_revision
	var deaths_before := horde.deaths
	var damage_before := horde.damage_dealt
	var gen := horde.generation(removed)
	var dead_signal_count := [0]
	horde.died.connect(func(_t: int) -> void: dead_signal_count[0] += 1)
	var effect := BurnEffectData.new()
	effect.duration = 1.0
	effect.tick_interval = DT
	horde.apply_effect(removed, effect)
	_check(effects.stack_count(removed) == 1, "effect exists before removal")
	horde.remove(removed)
	horde.remove(removed)
	_check(horde.target_revision == revision + 1 and horde.alive_count() == 1, "removal is idempotent and invalidates query")
	_check(horde.is_dead(removed) and not horde._dead[removed], "removal not actual death")
	_check(horde.is_same(removed, gen), "identity retained until retirement")
	horde.hurt(removed, initial_hp + 1.0)
	horde.apply_effect(removed, StatusEffectData.new())
	_check(horde.health(removed) == initial_hp and horde.deaths == deaths_before and horde.damage_dealt == damage_before and dead_signal_count[0] == 0, "removed target cannot take damage or die")
	_check(effects.stack_count(removed) == 1, "removed target cannot receive new effect")
	horde._physics_process(DT)
	_check(player.current_health == player_hp and horde.touching_player == 0, "removed contact cannot damage player")
	_check(horde.health(removed) == initial_hp and horde.damage_dealt == damage_before, "existing burn cannot tick on removed target")
	_check(horde._sep_vel[removed] == Vector2.ZERO and horde.pos[removed] == player.global_position, "removed row cannot move or push")
	var shape := Horde.HitShape.circle(1000.0)
	var hits := horde.query_hits(shape, player.global_position, true, false, Horde.NOBODY, 0)
	_check(hits.size() == 1 and hits[0] == live, "query excludes unavailable rows")
	for mode: WeaponData.TargetMode in [WeaponData.TargetMode.NEAREST, WeaponData.TargetMode.FARTHEST, WeaponData.TargetMode.RANDOM]:
		var picked := horde.pick(player.global_position, mode, 20)
		_check(picked.size() == 1 and picked[0] == horde.pos[live], "pick excludes unavailable rows")
	var probe := TargetProbe.new()
	horde.lend_targets(probe, true)
	_check(probe.inactive[removed] == 1 and probe.inactive[live] == 0, "native Shots receives same mask")
	# Real death increments revision once; synchronous listeners already see unavailable.
	var signal_saw_inactive := [false]
	horde.died.connect(func(t: int) -> void: signal_saw_inactive[0] = horde.is_dead(t))
	revision = horde.target_revision
	horde.hurt(live, horde.health(live) + 1.0)
	_check(horde.deaths == deaths_before + 1 and dead_signal_count[0] == 1 and signal_saw_inactive[0], "death exactly once; mask before signal")
	_check(horde.target_revision == revision + 1 and horde.alive_count() == 0, "death + remove invalidate once")
	horde._retire()
	_check(effects.stack_count(removed) == 0 and not horde.is_same(removed, gen), "retirement clears effects and generation")
	var reused := horde.spawn(GOBLIN, Vector2(50, 50))
	_check(reused == live and not horde.is_dead(reused) and horde.alive_count() == 1, "LIFO row reuse resets availability")
	_check(horde.is_dead(Horde.NOBODY) and horde.is_dead(1000000000), "invalid target unavailable")
	# Real batch of two projectiles: the first hit removes the next target without death.
	# The second projectile must keep flying, not be consumed by an obsolete native query.
	var next_target := horde.spawn(GOBLIN, Vector2(500, 50))
	var shots := Shots.new()
	shots.native_core = native
	world.add_child(shots)
	shots.set_physics_process(false)
	_check(shots.uses_native_core() == native, "requested Shots core active")
	var charge := Shots.Charge.new()
	charge.hits_enemies = true
	charge.damage = 1.0
	charge.crit_chance = 0.0
	var shot_a := shots.fire(ARROW, horde.pos[reused], Vector2.RIGHT, charge, player)
	var shot_b := shots.fire(ARROW, horde.pos[next_target], Vector2.RIGHT, charge, player)
	# Both shots are eligible for this manually driven step, independently of SceneTree phase.
	shots._born[shot_a] = -1
	shots._born[shot_b] = -1
	shots._young_hitters = 0
	var hit_targets: Array[int] = []
	shots.hit.connect(func(_shot: int, target: int) -> void:
		hit_targets.append(target)
		if target == reused:
			horde.remove(next_target)
	)
	shots._physics_process(DT)
	_check(hit_targets == [reused], "no stale hit signal after removal during projectile batch")
	var flying := shots.alive_rows()
	_check(flying.size() == 1 and flying[0] == shot_b, "second projectile survives invalidated target")
	_check_volley(horde, shots, reused)
	# Finish our manually driven frame; queued calls on freed objects will be discarded.
	horde._frame_end()
	world.free()
	return result


func _check_volley(horde: Horde, shots: Shots, shooter: int) -> void:
	# Change a shared weapon mid-volley. The earlier shots must retain their snapshots.
	var weapon := ARROW.duplicate() as ProjectileWeaponData
	weapon.lifetime = DT
	weapon.weapon_bonuses = {"speed": 1.0}
	weapon.on_hit_effects = [BurnEffectData.new()]
	weapon.spawn_row_projectile(horde, shooter, Vector2.UP)
	weapon.spawn_row_projectile(horde, shooter, Vector2.UP)
	var first := shots.alive_rows()[-1]
	var original := shots._charge[first]
	var old_damage := original.damage
	weapon.weapon_bonuses["speed"] = 2.0
	weapon.spawn_row_projectile(horde, shooter, Vector2.UP)
	_check(shots._charge[shots.alive_rows()[-1]].weapon_bonuses["speed"] == 2.0, "in-place bonus change")
	weapon.on_hit_effects.clear()
	weapon.spawn_row_projectile(horde, shooter, Vector2.UP)
	_check(shots._charge[shots.alive_rows()[-1]].on_hit_effects.is_empty(), "in-place effect change")
	weapon.damage += 3.0
	weapon.spawn_row_projectile(horde, shooter, Vector2.UP)
	var row := shots.alive_rows()[-1]
	_check(shots._charge[row].damage == old_damage + 3.0, "updated damage")
	_check(original.damage == old_damage and original.weapon_bonuses["speed"] == 1.0
		and original.on_hit_effects.size() == 1, "earlier snapshot intact")
	# Force the same slot through rectangle -> circle -> rectangle.
	shots._born.fill(-1)
	shots._physics_process(DT)
	var circle := CircleShape2D.new()
	circle.radius = 6.0
	weapon.collision_shape = circle
	weapon.spawn_row_projectile(horde, shooter, Vector2.RIGHT)
	_check(shots.alive_rows()[-1] == row and shots._shape[row] == -1
		and shots._radius[row] == 6.0 * weapon.projectile_scale, "circle replaces rectangle")
	shots._born[row] = -1
	shots._physics_process(DT)
	weapon.collision_shape = ARROW.collision_shape
	weapon.spawn_row_projectile(horde, shooter, Vector2.UP)
	_check(shots.alive_rows()[-1] == row and shots._radius[row] < 0 and shots._shape[row] >= 0,
		"rectangle replaces circle")
	var at := shots.pos[row]
	_check(shots._hit_shape[row].touches(at, at + Vector2.UP * 20, 1)
		and not shots._hit_shape[row].touches(at, at + Vector2.RIGHT * 20, 1), "rotated rectangle")
