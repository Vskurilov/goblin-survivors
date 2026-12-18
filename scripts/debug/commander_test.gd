extends Node2D
## F6: один или несколько отрядов в общей Horde. K — убить ближайшего лидера.

enum Phase { WAIT, APPROACH, SIGNAL, CHARGE, RECOVER }
const RANGED_DISTANCE_MULT := 1.2

@export_group("Командир и отряд")
## Сколько рядовых появляется вместе с этим командиром.
@export_range(0, 60) var escort_count := 12
## Здоровье командира при появлении.
@export_range(1, 500) var commander_hp := 18
## Дистанция до героя. Для попадания выбирайте меньше дальности натиска (скорость × время).
@export_range(50, 1500, 1, "suffix:px") var commander_distance := 512.0
## Скорость сближения с убегающим героем и предел скорости отхода.
@export_range(10, 300, 1, "suffix:px/s") var closing_speed := 120.0
## Время от гибели командира до прихода замены.
@export_range(1, 60, 0.1, "suffix:с") var respawn_seconds := 10.0
## Общий спавнер: только рядовые. Учитывается на первом узле Commander.
@export var only_grunts := false
## Цвет знамени, круга и меток отряда.
@export var team_color := Color("ffcb52")

@export_group("Сбор гоблинов")
## Радиус видимого круга. В натиск идут рядовые, попавшие внутрь.
@export_range(50, 500, 1, "suffix:px") var aura_radius := 255.0
## Во сколько раз зона сбора с тыла больше видимого круга.
@export_range(1, 6, 0.1) var gather_multiplier := 3.0
## На какой доле радиуса ауры гоблины перестают сближаться с командиром.
@export_range(0, 100, 1, "suffix:%") var hold_percent := 55.0

@export_group("Натиск")
## Время от появления стрелок до запуска волны.
@export_range(0.05, 5, 0.05, "suffix:с") var warning_seconds := 1.2
## Скорость командира во время подготовки в процентах от обычной.
@export_range(0, 100, 1, "suffix:%") var cast_speed_percent := 80.0
## Продолжительность рывка. Вместе со скоростью определяет длину стрелки.
@export_range(0.2, 4, 0.05, "suffix:с") var charge_seconds := 1.4
## Базовая скорость волны. Задние ряды ускоряются, чтобы догнать передние.
@export_range(100, 1000, 1, "suffix:px/s") var charge_speed := 460.0
## Пауза после окончания натиска до следующей подготовки.
@export_range(0, 30, 0.05, "suffix:с") var recovery_seconds := 3.0

# Один приказ для всех гоблинов в круге. state хранит номер приказа,
# timer — задержку ряда, aim — скорость рывка до конца стрелки.
class Orders:
	var phase := Phase.WAIT
	var serial := 0
	var direction := Vector2.ZERO
	var elapsed := 0.0
	var gather_speed := 0.0
	var center := Vector2.ZERO
	var facing := Vector2.LEFT
	var aura_radius := 0.0
	var gather_radius := 0.0
	var hold_radius := 0.0
	var march := Vector2.ZERO

	func in_aura(offset: Vector2) -> bool:
		return offset.length_squared() <= aura_radius * aura_radius

	func velocity(horde: Horde, t: int, delta: float) -> Vector2:
		if phase == Phase.CHARGE and horde.state[t] == serial:
			return horde.aim[t] if elapsed >= horde.timer[t] else march
		var offset := horde.pos[t] - center
		# В строю копируем марш. На подходе с тыла меняем только направление.
		var remaining := offset.length() - hold_radius
		if offset.dot(facing) >= 0.0 or remaining <= 0.0:
			return march
		var toward := -offset.normalized()
		if march.is_zero_approx():
			return toward * minf(gather_speed, remaining / delta)
		var course := march + toward * (remaining * 4.0)
		return course.normalized() * gather_speed if not course.is_zero_approx() else march


class Formation extends ChaseBehaviorData:
	var teams: Array[Orders] = []
	var next_serial := 0
	# Шаман собирает только свободных бойцов. Поколение защищает от повторного
	# использования строки Horde между двумя проверками области сбора.
	var followers: Dictionary[int, int] = {}
	var rally_point := Vector2.ZERO
	var rally_velocity := Vector2.ZERO
	var rally_radius := 0.0

	func select(horde: Horde, t: int) -> Orders:
		var closest: Orders
		var best := INF
		for team in teams:
			if team.phase == Phase.WAIT:
				continue
			# До конца рывка другой отряд не может перехватить бойца.
			if team.phase == Phase.CHARGE and horde.state[t] == team.serial:
				return team
			var offset := horde.pos[t] - team.center
			var d2 := offset.length_squared()
			if d2 >= best or d2 > team.gather_radius * team.gather_radius:
				continue
			if team.in_aura(offset) or offset.dot(team.facing) < 0.0:
				best = d2
				closest = team
		return closest

	func _get_velocity(horde: Horde, t: int, player_pos: Vector2, delta: float) -> Vector2:
		var team := select(horde, t)
		if team != null:
			return team.velocity(horde, t, delta)
		if followers.has(t) and horde.is_same(t, followers[t]):
			var offset := rally_point - horde.pos[t]
			var remaining := maxf(0.0, offset.length() - rally_radius)
			return rally_velocity + offset.normalized() * minf(remaining * 4.0, horde.speed[t] * 2.0)
		return super._get_velocity(horde, t, player_pos, delta)


class Flank extends EnemyBehaviorData:
	func _get_velocity(horde: Horde, t: int, _player_pos: Vector2, _delta: float) -> Vector2:
		return horde.aim[t]


@onready var horde: Horde = $"../Horde"
@onready var player: Player = $"../Scene/Player"
@onready var spawner := $"../Spawner"
var leader := Horde.NOBODY
var _generation := -1
var _orders := Orders.new()
var _goblin: EnemyData
var _commander: EnemyData
var _time_left := 2.0
var _formation: Formation
var _squads: Array[Node] = []
var _side := Vector2.RIGHT
var _origin := Vector2.ZERO
var _break_time := 0.0
var _members := PackedInt32Array()


func _ready() -> void:
	process_physics_priority = -3 # До сбора шамана (-2) и движения Horde (-1).
	# Readability собирает копии EnemyData в своём _ready.
	get_parent().ready.connect(_setup, CONNECT_ONE_SHOT)


func _setup() -> void:
	# Первый узел готовит пул и обновляет все отряды по одному снимку позиций.
	for sibling in get_parent().get_children():
		if sibling.get_script() == get_script():
			_squads.append(sibling)
	if _squads[0] != self:
		set_physics_process(false)
		set_process_unhandled_key_input(false)
		return
	# Readability уже скопировал поведение лучника и шамана. Повторы в пуле — вес.
	var adjusted := {}
	for data: EnemyData in spawner.enemy_pool:
		if data.behavior is RangedBehaviorData and not adjusted.has(data.behavior):
			var ranged := data.behavior as RangedBehaviorData
			ranged.preferred_distance *= RANGED_DISTANCE_MULT
			adjusted[ranged] = true
		if data.texture == preload("res://media/enemies/goblin_grunt.png"):
			_goblin = data
		elif data.texture == preload("res://media/enemies/orc_brute.png"):
			_commander = data.duplicate()
	if not _goblin or not _commander:
		push_error("CommanderTest: в пуле нужны гоблин и орк.")
		set_physics_process(false)
		return
	if only_grunts:
		spawner.enemy_pool.assign([_goblin])
	_formation = Formation.new()
	_formation.separation_response = _goblin.behavior.separation_response
	_formation.max_separation_speed = _goblin.behavior.max_separation_speed
	_goblin.behavior = _formation
	for i in _squads.size():
		_squads[i]._configure(_formation, _goblin, _commander.duplicate(), i, _squads.size())


func _configure(formation: Formation, grunt: EnemyData, boss: EnemyData, index: int, count: int) -> void:
	_formation = formation
	_formation.teams.append(_orders)
	_goblin = grunt
	_commander = boss
	_side = Vector2.from_angle(TAU * index / count)
	_time_left = 2.0 + index * 1.6
	var flank := Flank.new()
	flank.separation_response = boss.behavior.separation_response
	flank.max_separation_speed = boss.behavior.max_separation_speed
	_commander.behavior = flank
	_commander.enemy_name = "Командир"
	_commander.health = commander_hp
	_commander.speed = closing_speed
	_commander.draw_order = 10
	horde.died.connect(_on_death)


func _spawn() -> void:
	if horde.alive_count() >= spawner.max_alive:
		return
	var half_width := get_viewport_rect().size.x * 0.5 / get_viewport().get_camera_2d().zoom.x
	var at := player.global_position + _side * (half_width + 70.0)
	leader = horde.spawn(_commander, at)
	if leader == Horde.NOBODY:
		return
	_generation = horde.generation(leader)
	_orders.phase = Phase.APPROACH
	# Выводим конвой с той же стороны, без жёстких мест в строю.
	var count := mini(escort_count, spawner.max_alive - horde.alive_count())
	for i in count:
		var offset := Vector2.from_angle(TAU * i / count) * 145.0
		horde.spawn(_goblin, at + offset)
	if _formation.teams.size() == 1:
		_side = -_side


func _alive() -> bool:
	return horde.is_same(leader, _generation) and not horde.is_dead(leader)


func _charge_range() -> float:
	return charge_speed * charge_seconds


func _physics_process(delta: float) -> void:
	for squad in _squads:
		squad._prepare(delta)
	for squad in _squads:
		if squad._alive():
			squad._advance(delta)


func _prepare(delta: float) -> void:
	_time_left -= delta
	if _break_time > 0:
		_break_time = maxf(0, _break_time - delta)
		queue_redraw()
	if leader == Horde.NOBODY and _time_left <= 0:
		_spawn()
	if leader == Horde.NOBODY:
		return
	if not _alive():
		_disband(false)
		return
	var at := horde.pos[leader]
	_orders.center = at
	_orders.aura_radius = aura_radius
	_orders.gather_radius = aura_radius * gather_multiplier
	_orders.hold_radius = aura_radius * hold_percent / 100.0
	var facing := at.direction_to(player.global_position)
	if not facing.is_zero_approx():
		_orders.facing = facing


func _advance(delta: float) -> void:
	var at := _orders.center
	var distance := at.distance_to(player.global_position)
	match _orders.phase:
		Phase.APPROACH:
			if distance <= commander_distance + 3.2 and _time_left <= 0:
				_signal_charge(at)
		Phase.SIGNAL:
			if _time_left <= 0:
				# За время сигнала состав круга мог измениться.
				_collect_wave(at)
				_orders.phase = Phase.CHARGE
				_orders.elapsed = 0.0
				_time_left = charge_seconds
		Phase.CHARGE:
			_orders.elapsed += delta
			if _time_left <= 0:
				_orders.phase = Phase.RECOVER
				_members.clear()
				_time_left = recovery_seconds
		Phase.RECOVER:
			if _time_left <= 0:
				_orders.phase = Phase.APPROACH
	_update_march(distance)
	queue_redraw()


func _update_march(distance: float) -> void:
	# Небольшой запас внутри дистанции каста, чтобы войти в неё без колебаний.
	# Отрицательная радиальная скорость означает отход от игрока.
	var gap := distance - commander_distance
	var radial := player.velocity.dot(_orders.facing)
	var casting := _orders.phase == Phase.SIGNAL
	if casting:
		# Не компенсируем замедление ускоренным догоном до конца каста.
		gap = minf(gap, 0.0)
	var pace := maxf(-closing_speed, radial + clampf(gap * 6.0, -closing_speed, closing_speed))
	var mult := cast_speed_percent / 100.0 if casting else 1.0
	var velocity := _orders.facing * pace
	if _formation.teams.size() > 1:
		# Возвращаемся на свой фланг по касательной, не ломая дистанцию каста.
		var outward := -_orders.facing
		var turn := clampf(outward.angle_to(_side), -1.0, 1.0)
		velocity += outward.rotated(PI / 2.0) * turn * closing_speed
	horde.aim[leader] = velocity * mult
	_orders.march = horde.aim[leader] * horde.speed_mult[leader]
	# Когда командир стоит, дальние гоблины ещё должны успеть подойти.
	if _orders.march.length_squared() < 1.0:
		_orders.march = Vector2.ZERO
		horde.aim[leader] = Vector2.ZERO
		_orders.gather_speed = closing_speed * mult
	else:
		_orders.gather_speed = _orders.march.length()


func _signal_charge(at: Vector2) -> void:
	# Не меняем направление после сигнала: игрок может уйти вбок.
	_orders.direction = _orders.facing
	_collect_wave(at)
	if _members.is_empty():
		_time_left = 0.4
		return
	_orders.phase = Phase.SIGNAL
	_time_left = warning_seconds


func _collect_wave(at: Vector2) -> void:
	_members.clear()
	_formation.next_serial += 1
	_orders.serial = _formation.next_serial
	for t in horde.query_hits(Horde.HitShape.circle(aura_radius), at, true, false, leader, 0):
		var offset := horde.pos[t] - at
		if horde.data_of(t) != _goblin or not _orders.in_aura(offset):
			continue
		if _formation.select(horde, t) != _orders:
			continue
		horde.state[t] = _orders.serial
		var projection := offset.dot(_orders.direction)
		var delay := minf((1.0 - projection / aura_radius) * 0.09, charge_seconds * 0.2)
		horde.timer[t] = delay
		# Даже задний ряд должен достичь конца стрелки за оставшееся время.
		horde.aim[t] = _orders.direction * (maxf(0.0, _charge_range() - projection) / (charge_seconds - delay))
		_members.append(t)


func _on_death(t: int) -> void:
	if t == leader and horde.is_same(t, _generation):
		_disband(true)


func _disband(killed: bool) -> void:
	if killed:
		_origin = horde.pos[leader]
		_break_time = 0.7
	_orders.phase = Phase.WAIT
	_members.clear()
	leader = Horde.NOBODY
	_time_left = respawn_seconds
	queue_redraw()


func _unhandled_key_input(event: InputEvent) -> void:
	if not event.pressed or event.echo or event.keycode != KEY_K:
		return
	var nearest := Horde.NOBODY
	var best := INF
	for squad in _squads:
		if squad._alive():
			var d2 := player.global_position.distance_squared_to(horde.pos[squad.leader])
			if d2 < best:
				best = d2
				nearest = squad.leader
	if nearest != Horde.NOBODY:
		horde.hurt(nearest, horde.health(nearest))
		get_viewport().set_input_as_handled()


func _draw() -> void:
	if _break_time > 0:
		for i in 8:
			var start := TAU * i / 8.0
			draw_arc(_origin, aura_radius + (0.7 - _break_time) * 95, start, start + 0.44,
				12, Color(1, 0.85, 0.4, _break_time), 5)
	if not _alive():
		return
	var at := horde.pos[leader]
	var gold := team_color
	var warning := _orders.phase == Phase.SIGNAL
	var accent := Color("ff5749") if warning else gold
	draw_arc(at, aura_radius, 0, TAU, 64, Color(accent, 0.65), 3)
	if warning:
		var forward := _orders.direction
		var side := forward.orthogonal()
		var end := at + forward * _charge_range()
		draw_line(at, end, Color(1, 0.18, 0.07, 0.17), aura_radius * 1.5)
		for i in 3:
			var tip := at.lerp(end, 0.5 + 0.25 * i)
			for sign_x in [-1, 1]:
				draw_line(tip, tip - forward * 32 + side * 35 * sign_x, accent, 8)
		draw_arc(at, aura_radius - 9, -PI / 2, TAU * (1.0 - _time_left / warning_seconds) - PI / 2, 64, gold, 6)
	for t in _members:
		if not horde.is_dead(t) and horde.data_of(t) == _goblin and horde.state[t] == _orders.serial:
			draw_circle(horde.pos[t] + Vector2.UP * 35, 6, team_color)
	# Знамя над головой и здоровье командира.
	var flag := at + Vector2(-32, -132)
	draw_line(flag, flag + Vector2.DOWN * 60, Color("331b20"), 7)
	draw_colored_polygon(PackedVector2Array([flag, flag + Vector2(70, 0), flag + Vector2(53, 17),
		flag + Vector2(70, 34), flag + Vector2(0, 34)]), Color("a71c32"))
	draw_circle(flag + Vector2(24, 17), 10, gold)
	draw_rect(Rect2(at + Vector2(-53, -88), Vector2(106, 13)), Color("27151a"))
	draw_rect(Rect2(at + Vector2(-50, -85), Vector2(100 * horde.health(leader) / commander_hp, 7)), gold)
