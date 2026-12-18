extends Node2D
## F6: три командира и один шаман. J прерывает ритуал смертью шамана.
signal exploded

const Command = preload("res://scripts/debug/commander_test.gd")
const MAGIC := Color("71ffdd")
const DANGER := Color("ff452c")

@export_group("Шаман")
## Здоровье шамана при появлении.
@export_range(1, 500) var shaman_hp := 18
## Дистанция, которую шаман старается удерживать до героя.
@export_range(100, 1500, 1, "suffix:px") var shaman_distance := 620.0
## Скорость сближения и отхода шамана.
@export_range(10, 300, 1, "suffix:px/s") var closing_speed := 100.0
## Время от гибели шамана до прихода замены.
@export_range(1, 60, 0.1, "suffix:с") var respawn_seconds := 10.0

@export_group("Сбор и ритуал")
## Максимальный размер свиты и число гоблинов, питающих ритуал.
@export_range(1, 150) var follower_limit := 50
## Радиус видимого круга. Внутри учитываются и проходящие отряды.
@export_range(50, 500, 1, "suffix:px") var aura_radius := 255.0
## Во сколько раз зона сбора с тыла больше видимого круга.
@export_range(1, 6, 0.1) var gather_multiplier := 3.0
## Дистанция ожидания свиты в процентах от радиуса ауры.
@export_range(0, 100, 1, "suffix:%") var hold_percent := 48.0
## Время между фиксацией позиции героя и взрывом. Не включает зарядку.
@export_range(0.05, 10, 0.05, "suffix:с") var cast_seconds := 1.8
## Задевает ли взрыв союзников шамана.
@export var friendly_fire := true

@export_group("Зарядка до каста")
## Время полной зарядки при 5 гоблинах. При меньшем числе зарядка замедляется.
@export_range(0.1, 60, 0.1, "suffix:с") var charge_at_5 := 15.0
## Время полной зарядки при 15 гоблинах.
@export_range(0.1, 60, 0.1, "suffix:с") var charge_at_15 := 8.0
## Время полной зарядки при 30 гоблинах.
@export_range(0.1, 60, 0.1, "suffix:с") var charge_at_30 := 4.0
## Время полной зарядки при 50 и более гоблинах.
@export_range(0.1, 60, 0.1, "suffix:с") var charge_at_50 := 3.0

@export_group("Радиус взрыва")
## Радиус при 1–5 гоблинах. Между порогами значения меняются плавно.
@export_range(10, 800, 1, "suffix:px") var radius_at_5 := 100.0
## Радиус при 15 гоблинах.
@export_range(10, 800, 1, "suffix:px") var radius_at_15 := 150.0
## Радиус при 30 гоблинах.
@export_range(10, 800, 1, "suffix:px") var radius_at_30 := 200.0
## Радиус при 50 и более гоблинах.
@export_range(10, 800, 1, "suffix:px") var radius_at_50 := 250.0

@export_group("Урон взрыва")
## Урон при 1–5 гоблинах. Между порогами значения меняются плавно.
@export_range(0, 500, 0.5) var damage_at_5 := 10.0
## Урон при 15 гоблинах.
@export_range(0, 500, 0.5) var damage_at_15 := 20.0
## Урон при 30 гоблинах.
@export_range(0, 500, 0.5) var damage_at_30 := 30.0
## Урон при 50 и более гоблинах.
@export_range(0, 500, 0.5) var damage_at_50 := 40.0

@onready var commander: Command = $"../Commander"
@onready var horde: Horde = $"../Horde"
@onready var player: Player = $"../Scene/Player"
var formation: Command.Formation
var shaman := Horde.NOBODY
var _generation := -1
var _data: EnemyData
var _spawn_in := 2.0
var _scan_in := 0.0
var nearby := 0
var energy := 0.0
var cast_left := 0.0
var _target := Vector2.ZERO
var _radius := 0.0
var _damage := 0.0
var _flash := 0.0


func _ready() -> void:
	# После приказов командиров, перед движением Horde.
	process_physics_priority = -2
	_data = preload("res://resources/enemy/mage/mage.tres").duplicate()
	_data.enemy_name = "Шаман"
	_data.texture = preload("res://media/enemies/goblin_shaman.png")
	_data.visual_scale = 2.5
	_data.pixel_art = true
	_data.draw_order = 11
	_data.health = shaman_hp
	_data.speed = closing_speed
	_data.mass = 100.0
	_data.behavior = Command.Flank.new()
	horde.died.connect(_on_death)


func _alive() -> bool:
	return horde.is_same(shaman, _generation) and not horde.is_dead(shaman)


func _physics_process(delta: float) -> void:
	if shaman == Horde.NOBODY:
		_spawn_in -= delta
		if _spawn_in > 0.0 or horde.alive_count() >= commander.spawner.max_alive:
			return
		formation = commander._formation
		shaman = horde.spawn(_data, player.global_position + Vector2.LEFT * 1000.0)
		if shaman == Horde.NOBODY:
			return
		_generation = horde.generation(shaman)
	if not _alive():
		_release()
		return
	var at := horde.pos[shaman]
	var facing := at.direction_to(player.global_position)
	var gap := at.distance_to(player.global_position) - shaman_distance
	var pace := maxf(-_data.speed, player.velocity.dot(facing) + clampf(gap * 4.0, -_data.speed, _data.speed))
	horde.aim[shaman] = facing * pace
	formation.rally_point = at
	formation.rally_velocity = horde.aim[shaman] * horde.speed_mult[shaman]
	formation.rally_radius = aura_radius * hold_percent / 100.0
	_scan_in -= delta
	if _scan_in <= 0.0:
		_recruit(at, facing)
		_scan_in = 0.15
	_flash = maxf(0.0, _flash - delta)
	if cast_left > 0.0:
		cast_left -= delta
		if cast_left < 0.000001:
			cast_left = 0.0
			_strike()
	elif nearby > 0:
		var power := _power(nearby)
		energy = minf(1.0, energy + delta / power.x)
		if is_equal_approx(energy, 1.0):
			energy = 1.0
			# Цель и мощность фиксируются в начале каста: можно увести волну под удар.
			_target = player.global_position
			_radius = power.y
			_damage = power.z
			cast_left = cast_seconds
	queue_redraw()


func _recruit(at: Vector2, facing: Vector2) -> void:
	var inner := aura_radius
	var outer := inner * gather_multiplier
	var candidates: Array[int] = []
	var retained: Dictionary[int, int] = {}
	nearby = 0
	for t in horde.query_hits(Horde.HitShape.circle(outer), at, true, false, shaman, 0):
		if horde.data_of(t) != commander._goblin:
			continue
		var offset := horde.pos[t] - at
		var d2 := offset.length_squared()
		if d2 <= inner * inner:
			# Проходящий отряд тоже питает ритуал, но сохраняет приказ командира.
			nearby = mini(nearby + 1, follower_limit)
		elif d2 > outer * outer or offset.dot(facing) >= 0.0:
			continue
		if formation.select(horde, t) != null:
			continue
		if retained.size() < follower_limit and formation.followers.get(t, -1) == horde.generation(t):
			retained[t] = horde.generation(t)
		else:
			candidates.append(t)
	if retained.size() < follower_limit:
		candidates.sort_custom(func(a: int, b: int) -> bool:
			return at.distance_squared_to(horde.pos[a]) < at.distance_squared_to(horde.pos[b]))
		for i in mini(follower_limit - retained.size(), candidates.size()):
			var t: int = candidates[i]
			retained[t] = horde.generation(t)
	formation.followers = retained


func _power(count: int) -> Vector3:
	# Компоненты: секунды до полного заряда, радиус и урон.
	var first := Vector3(charge_at_5, radius_at_5, damage_at_5)
	if count < 5:
		first.x *= 5.0 / count
		return first
	var second := Vector3(charge_at_15, radius_at_15, damage_at_15)
	if count <= 15:
		return first.lerp(second, inverse_lerp(5, 15, count))
	var third := Vector3(charge_at_30, radius_at_30, damage_at_30)
	if count <= 30:
		return second.lerp(third, inverse_lerp(15, 30, count))
	var last := Vector3(charge_at_50, radius_at_50, damage_at_50)
	return third.lerp(last, inverse_lerp(30, 50, mini(count, 50)))


func _strike() -> void:
	energy = 0.0
	_flash = 0.32
	exploded.emit()
	for t in horde.query_hits(Horde.HitShape.circle(_radius), _target, friendly_fire, true, shaman, 0):
		horde.hurt(t, _damage)


func _on_death(t: int) -> void:
	if t == shaman and horde.is_same(t, _generation):
		_release()


func _release() -> void:
	formation.followers.clear()
	shaman = Horde.NOBODY
	_spawn_in = respawn_seconds
	_scan_in = 0.0
	nearby = 0
	energy = 0.0
	cast_left = 0.0
	_flash = 0.0
	queue_redraw()


func _unhandled_key_input(event: InputEvent) -> void:
	if event.pressed and not event.echo and event.keycode == KEY_J and _alive():
		horde.hurt(shaman, horde.health(shaman))
		get_viewport().set_input_as_handled()


func _draw() -> void:
	if not _alive():
		return
	var at := horde.pos[shaman]
	draw_arc(at, aura_radius, 0, TAU, 64, Color(MAGIC, 0.65), 4)
	draw_circle(at, 52 + 45 * energy, Color(MAGIC, 0.12 + energy * 0.4))
	draw_arc(at, 57, -PI / 2, TAU * energy - PI / 2, 48, MAGIC, 7)
	var label := "%d/%d" % [nearby, follower_limit]
	var font := ThemeDB.fallback_font
	var pos := at + Vector2(-65, -80)
	draw_string_outline(font, pos, label, HORIZONTAL_ALIGNMENT_CENTER, 130, 36, 9, Color.BLACK)
	draw_string(font, pos, label, HORIZONTAL_ALIGNMENT_CENTER, 130, 36, MAGIC)
	if cast_left > 0.0:
		var progress := 1.0 - cast_left / cast_seconds
		draw_circle(_target, _radius, Color(DANGER, 0.18))
		draw_arc(_target, _radius, 0, TAU, 64, DANGER, 6)
		draw_arc(_target, _radius * (1.0 - progress), 0, TAU, 64, Color("fff3ac"), 6)
	elif _flash > 0.0:
		draw_circle(_target, _radius, Color("fff3ac", _flash * 2.5))
		draw_arc(_target, _radius, 0, TAU, 64, DANGER, 10)
