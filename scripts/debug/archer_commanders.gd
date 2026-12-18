extends Node2D
## F6: два стрелковых отряда. L — убрать ближайшего командира лучников.
const Command = preload("res://scripts/debug/commander_test.gd")
const POISON := preload("res://media/enemies/poison_arrow.svg")
const PLAIN := preload("res://media/enemies/archer_arrow.svg")
const RECRUITS := 10
const CAP := 20

@export_group("Подкрепление")
## Раз в этот срок с появления командира восполняется недостача до 10 лучников.
@export_range(1, 300, 1, "suffix:с") var reinforcement_interval := 90.0

@export_group("Залп")
## За сколько секунд до выстрела лучники фиксируют позицию игрока.
@export_range(0.05, 3.0, 0.05, "suffix:с") var draw_time := 0.5
## Время между залпами, включая подготовку. Должно быть больше Draw Time.
@export_range(0.1, 30.0, 0.05, "suffix:с") var volley_interval := 6.5
## Максимальное отклонение точки прицеливания от игрока. 0 — все целятся в одну точку.
@export_range(0, 600, 1, "suffix:px") var cloud_radius := 145.0
## Средняя скорость отравленных стрел.
@export_range(100, 1200, 5, "suffix:px/s") var arrow_speed := 400.0
## Отклонение скорости в обе стороны, в процентах.
@export_range(0, 50, 1, "suffix:%") var speed_variation := 10.0

@export_group("Дистанция до игрока")
## Дистанция, которую старается удерживать командир лучников.
@export_range(100, 2200, 1, "suffix:px") var commander_distance := 1236.0
## Дистанция стрельбы после гибели командира.
@export_range(50, 1200, 1, "suffix:px") var free_distance := 300.0

class Company:
	var leader := Horde.NOBODY
	var generation := -1
	var archers: Dictionary[int, int] = {}
	var side: Vector2
	var color: Color
	var next: float
	var reinforcement_left: float
	var drawing := false
	var target: Vector2

	func _init(angle: float, tint: Color, delay: float) -> void:
		side = Vector2.from_angle(angle)
		color = tint
		next = delay

var companies: Array[Company] = [
	Company.new(-0.45, Color("ff9851"), 2.0),
	Company.new(PI - 0.45, Color("c2ff59"), 5.25)
]
var free_archers: Dictionary[int, int] = {}
var _captain: EnemyData
var _archer: EnemyData
var _volley_arrows: Array[ProjectileWeaponData] = []
var _plain: ProjectileWeaponData
var _rng := RandomNumberGenerator.new()
@onready var horde: Horde = $"../Horde"
@onready var player: Player = $"../Scene/Player"
@onready var spawner := $"../Spawner"


func _ready() -> void:
	process_physics_priority = -2
	spawner.min_despawn_distance = maxf(2700.0, commander_distance + 1200.0)
	_archer = preload("res://resources/enemy/archer/archer.tres").duplicate()
	_archer.texture = preload("res://media/enemies/goblin_archer.png")
	_archer.visual_scale = 1.5
	_archer.pixel_art = true
	# Обе роли получают вектор движения через Horde.aim. Обычная автоатака
	# лучника здесь не запускается: момент выстрела выбирает отряд.
	_archer.behavior = Command.Flank.new()
	_captain = _archer.duplicate()
	_captain.enemy_name = "Командир лучников"
	_captain.visual_scale = 3.0
	_captain.health = 18
	_captain.mass = 100.0
	_captain.draw_order = 10
	var bow := preload("res://resources/enemy/archer/archer_weapon.tres")
	# Небольшой разброс скоростей даёт глубину облака при одновременном выпуске.
	# Снаряды одной скорости используют общий снимок оружия.
	for i in 9:
		var arrow := bow.duplicate() as ProjectileWeaponData
		arrow.texture = POISON
		arrow.projectile_speed = arrow_speed * (1.0 + (i - 4) * speed_variation / 400.0)
		_volley_arrows.append(arrow)
	_plain = bow.duplicate()
	_plain.texture = PLAIN
	_plain.on_hit_effects = []
	horde.died.connect(_on_death)
	$"../Shots".child_entered_tree.connect(_order_arrow)


func _order_arrow(view: Node) -> void:
	if view is MultiMeshInstance2D and view.texture == POISON:
		view.z_index = 1


func _alive(t: int, generation: int) -> bool:
	return horde.is_same(t, generation) and not horde.is_dead(t)


func _spawn(team: Company) -> void:
	if horde.alive_count() + RECRUITS + 1 > spawner.max_alive:
		return
	var at := player.global_position + team.side * commander_distance
	team.leader = horde.spawn(_captain, at)
	if team.leader == Horde.NOBODY:
		return
	team.generation = horde.generation(team.leader)
	team.next = 3.0 - draw_time # Первый залп через 3 с после появления.
	team.reinforcement_left = reinforcement_interval
	_reinforce(team)
	# Остатки разбитого отряда получают приказ только от нового командира.
	for t: int in free_archers.keys():
		if team.archers.size() >= CAP:
			break
		if _alive(t, free_archers[t]):
			team.archers[t] = free_archers[t]
		free_archers.erase(t)


func _reinforce(team: Company) -> void:
	# Дополнительные стрелки из разбитых отрядов не увеличивают штат.
	var at := horde.pos[team.leader]
	var outward := player.global_position.direction_to(at)
	if outward.is_zero_approx():
		outward = team.side
	for i in range(team.archers.size(), RECRUITS):
		if horde.alive_count() >= spawner.max_alive:
			break
		var t := horde.spawn(_archer, at + _slot(outward, i))
		if t != Horde.NOBODY:
			team.archers[t] = horde.generation(t)


func _slot(outward: Vector2, i: int) -> Vector2:
	# Дуга с глубиной в несколько рядов, чтобы стрелы шли не одной линией.
	var lane := i % RECRUITS - 4.5
	var depth := 70.0 + (i % 3) * 55.0 - lane * lane * 4.0
	if i >= RECRUITS:
		depth += 90.0
	return outward * depth + outward.orthogonal() * lane * 62.0


func _physics_process(delta: float) -> void:
	for team in companies:
		team.next -= delta
		if is_zero_approx(team.next):
			team.next = 0.0
		if team.leader == Horde.NOBODY:
			if team.next <= 0.0:
				_spawn(team)
			continue
		if not _alive(team.leader, team.generation):
			_disband(team)
			continue
		_update_team(team)
		# После удаления погибших и отставших из строя. Таймер залпа независим.
		team.reinforcement_left -= delta
		if team.reinforcement_left <= 0.000001:
			team.reinforcement_left += reinforcement_interval
			_reinforce(team)
	_update_free(delta)
	queue_redraw()


func _update_team(team: Company) -> void:
	var at := horde.pos[team.leader]
	var outward := player.global_position.direction_to(at)
	var distance := at.distance_to(player.global_position)
	if not team.drawing and team.next <= 0.0 and distance < commander_distance + 200 and not team.archers.is_empty():
		team.drawing = true
		team.next = draw_time
		team.target = player.global_position
	var march := Vector2.ZERO
	if not team.drawing:
		var follow := player.velocity.dot(outward) + (commander_distance - distance) * 2.0
		# Можно догнать: отход не быстрее 65% скорости героя.
		march = outward * clampf(follow, -player.speed - 100.0, player.speed * 0.65)
		march += outward.rotated(PI / 2) * clampf(outward.angle_to(team.side), -1.0, 1.0) * 85.0
	horde.aim[team.leader] = march
	var slot := 0
	for t: int in team.archers.keys():
		if not _alive(t, team.archers[t]):
			team.archers.erase(t)
			continue
		var offset := at + _slot(outward, slot) - horde.pos[t]
		horde.aim[t] = Vector2.ZERO if team.drawing else march + (offset * 3.0).limit_length(250.0)
		slot += 1
	if team.drawing and team.next <= 0.0:
		_volley(team)
		team.drawing = false
		team.next = maxf(0.0, volley_interval - draw_time)


func _volley(team: Company) -> void:
	var at := horde.pos[team.leader]
	for t: int in team.archers:
		if horde.pos[t].distance_to(at) > 480.0:
			continue
		# Независимый промах от позиции героя. Равномерный выбор радиуса
		# даёт больше попаданий у центра, независимо от места стрелка в строю.
		var offset := Vector2.from_angle(_rng.randf() * TAU) * _rng.randf_range(0.0, cloud_radius)
		var aim := team.target + offset
		var arrow := _volley_arrows[_rng.randi_range(0, _volley_arrows.size() - 1)]
		arrow.spawn_row_projectile(horde, t, horde.pos[t].direction_to(aim))


func _update_free(delta: float) -> void:
	for t: int in free_archers.keys():
		if not _alive(t, free_archers[t]):
			free_archers.erase(t)
			continue
		var at := horde.pos[t]
		var distance := at.distance_to(player.global_position)
		var pace := clampf((distance - free_distance) * 3.0, -_archer.speed, _archer.speed)
		horde.aim[t] = at.direction_to(player.global_position) * pace
		horde.timer[t] -= delta
		if distance <= free_distance + 30.0 and horde.timer[t] <= 0.0:
			var offset := Vector2.from_angle(_rng.randf() * TAU) * sqrt(_rng.randf()) * 75.0
			_plain.spawn_row_projectile(horde, t, at.direction_to(player.global_position + offset))
			horde.timer[t] = _plain.fire_rate / _plain.attack_speed_mult


func _on_death(t: int) -> void:
	for team in companies:
		if t == team.leader and horde.is_same(t, team.generation):
			_disband(team)
			return


func _disband(team: Company) -> void:
	for t: int in team.archers:
		if _alive(t, team.archers[t]):
			free_archers[t] = team.archers[t]
			horde.timer[t] = _rng.randf_range(0.0, _plain.fire_rate)
	team.archers.clear()
	team.leader = Horde.NOBODY
	team.drawing = false
	team.next = 18.0


func _unhandled_key_input(event: InputEvent) -> void:
	if not event.pressed or event.echo or event.keycode != KEY_L:
		return
	var best := INF
	var nearest := Horde.NOBODY
	for team in companies:
		if _alive(team.leader, team.generation):
			var d2 := player.global_position.distance_squared_to(horde.pos[team.leader])
			if d2 < best:
				best = d2
				nearest = team.leader
	if nearest != Horde.NOBODY:
		horde.hurt(nearest, horde.health(nearest))
		get_viewport().set_input_as_handled()


func _draw() -> void:
	var canvas := get_canvas_transform()
	var half := get_viewport_rect().size * 0.5
	var bounds := half - Vector2(18, 30)
	for team in companies:
		if not _alive(team.leader, team.generation):
			continue
		var at := horde.pos[team.leader]
		var relative := canvas * at - half
		var ratio := maxf(absf(relative.x) / bounds.x, absf(relative.y) / bounds.y)
		var mark := at + Vector2.UP * 83
		var axis := Vector2.DOWN
		var scale_factor := 1.0
		if ratio > 1.0:
			mark = canvas.affine_inverse() * (half + relative / ratio)
			axis = relative.normalized()
			scale_factor = 0.34 / canvas.get_scale().x
		draw_set_transform(mark, axis.angle(), Vector2.ONE * scale_factor)
		draw_circle(Vector2.ZERO, 34, Color("23172a"))
		draw_colored_polygon(PackedVector2Array([Vector2(26,0), Vector2(-14,-21),
			Vector2(-5,0), Vector2(-14,21)]), team.color)
		if team.drawing:
			draw_arc(Vector2.ZERO, 39, 0, TAU * (1.0 - team.next / draw_time), 40, Color("fff3a1"), 7)
		draw_set_transform(Vector2.ZERO)
		if team.drawing and cloud_radius > 0.0:
			draw_arc(team.target, cloud_radius, 0, TAU, 64, Color(team.color, 0.65), 4)
