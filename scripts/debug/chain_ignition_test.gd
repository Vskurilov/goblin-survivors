extends SceneTree
## Godot --headless --fixed-fps 60 --script res://scripts/debug/chain_ignition_test.gd [-- gd]

var failures := 0
var paths: Array[PackedVector2Array] = []


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		push_error(message)


func _run() -> void:
	var main := preload("res://scenes/Main.tscn").instantiate()
	var h: Horde = main.get_node("Horde")
	h.native_core = not "gd" in OS.get_cmdline_user_args()
	main.get_node("Meadow").collisions_enabled = false
	root.add_child(main)
	current_scene = main
	main.get_node("Spawner/Timer").stop()
	var p: Player = main.get_node("Scene/Player")
	for timer in p.weapon_timers:
		timer.stop()
	var table: EffectTable = main.get_node("EffectTable")
	table.ignited.connect(func(path: PackedVector2Array, _c: Color): paths.append(path))
	var enemy: EnemyData = preload("res://resources/enemy/goblin/goblin.tres").duplicate()
	enemy.speed = 0.0
	enemy.health = 100.0
	var shock := SlowEffectData.new()
	shock.tags = ["Lightning"]
	var carrier := Shots.Charge.new()
	carrier.attack_speed_mult = 2.0
	carrier.crit_chance = 1.0
	carrier.crit_mult = 3.0
	var chain = preload("res://resources/reactions/chain_ignition.tres")
	chain.jumps = 3
	chain.jump_radius = 150.0
	for variant in 4:
		var line: Array[int] = []
		for i in 5:
			line.append(h.spawn(enemy, p.global_position + Vector2(250 + i * 120, variant * 300)))
		await physics_frame
		var burn := BurnEffectData.new()
		burn.tags = ["Fire"]
		burn.damage_per_tick = 2.0
		burn.tick_interval = 0.4
		burn.duration = 0.4
		var start := line[0]
		paths.clear()
		if variant == 2:
			chain.jumps = 1
		if variant == 3:
			chain.jump_radius = 100.0
		if variant == 0:
			h.apply_effect(start, burn, carrier)
			burn.damage_per_tick = 20.0
			burn.duration = 3.0
			h.hit_with_effects(start, 110.0, [shock])
		else:
			h.apply_effect(start, shock)
			h.apply_effect(line[1], shock)
			h.hit_with_effects(start, 1.0, [burn], carrier)
			_check(is_equal_approx(h.speed_mult[start], 0.6), "Lightning slow lost")
		for i in 29:
			await physics_frame
		var jumps := [3, 3, 1, 0][variant] as int
		_check(paths.size() == int(jumps > 0), "Recursive or missing ignition")
		if not paths.is_empty():
			_check(paths[0].size() == jumps + 1, "Wrong chain length")
		for i in range(1, 5):
			# Два тика по 2 × 3, даже после изменения ресурса источника.
			_check(h.health(line[i]) == (88.0 if i <= jumps else 100.0), "Damage %d:%d" % [variant, i])
			_check(table.stack_count(line[i]) == int(variant > 0 and i == 1), "Duration or slow")
	print("Chain ignition: ", "PASS" if failures == 0 else "FAIL")
	quit(int(failures > 0))
