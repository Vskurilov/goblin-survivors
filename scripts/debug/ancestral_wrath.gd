extends "res://scripts/debug/ultimate.gd"
## Удар по земле после замаха. В точке удара один раз поражает весь круг.

@export_group("Гнев предков")
## Радиус удара вокруг героя.
@export_range(100, 1000, 10, "suffix:px") var radius := 480.0
## Разовый урон молнией.
@export_range(1, 150, 1) var damage := 14.0
## На сколько процентов замедляются выжившие.
@export_range(0, 95, 5, "suffix:%") var slow_percent := 60
## Время действия замедления.
@export_range(0.1, 12, 0.1, "suffix:с") var slow_duration := 4.0

const WINDUP := 0.21
const FLASH := 0.52
const ICE_BLUE := Color("87deff")
var _shock := SlowEffectData.new()
var _effects: Array[StatusEffectData] = [_shock]
var _windup := 0.0
var _flash := 0.0
var _center: Vector2
var _arcs: Array[PackedVector2Array] = []


func _init() -> void:
	title = "Гнев предков"
	accent = ICE_BLUE
	_shock.tags = ["Lightning"]
	_shock.stack_group = &"ancestral_wrath"
	_shock.tint_color = ICE_BLUE


func _step(delta: float, trigger: bool) -> void:
	if trigger:
		_center = player.global_position
		_windup = WINDUP
		player.velocity = Vector2.ZERO
		player.get_node("PlayerAnimator").play_attack()
	player.movement_locked = _windup > 0.0
	if _windup > 0.0:
		_windup = maxf(0.0, _windup - delta)
		if _windup <= 0.0:
			_slam()
	elif _flash > 0.0:
		_flash = maxf(0.0, _flash - delta)
	else:
		return
	queue_redraw()


func _slam() -> void:
	_flash = FLASH
	_shock.duration = slow_duration
	_shock.slow_speed_mult = 1.0 - slow_percent * 0.01
	# До снимка Horde: проверяем свежие позиции, в том числе у новых строк.
	for t in horde.alive_rows():
		var offset := horde.pos[t] - _center
		var reach := radius + horde.data_of(t).body_radius
		if offset.length_squared() > reach * reach:
			continue
		horde.hit_with_effects(t, damage, _effects)
		if not horde.is_dead(t):
			_push(t, Vector2.from_angle(t * 2.4) if offset.is_zero_approx() else offset.normalized())
	feedback.thunder()
	_arcs.clear()
	for i in 12:
		var ray := Vector2.from_angle(i * TAU / 12)
		var bolt := _bolt(_center + ray * 45, _center + ray * radius, i)
		_arcs.append(bolt)
		_arcs.append(_bolt(bolt[5], _center + ray.rotated(0.28) * radius * 0.84, i + 12))


func _bolt(a: Vector2, b: Vector2, index: int) -> PackedVector2Array:
	var points := PackedVector2Array([a])
	var side := (b - a).orthogonal() * 0.055
	for i in range(1, 10):
		points.append(a.lerp(b, i * 0.1) + side * sin(index * 31.7 + i * 14.8))
	points.append(b)
	return points


func _draw() -> void:
	if _windup > 0:
		draw_arc(_center, radius, 0, TAU, 96, Color(ICE_BLUE, 0.55), 4, true)
		draw_arc(_center, radius * _windup / WINDUP, 0, TAU, 80, ICE_BLUE, 7, true)
		return
	if _flash <= 0:
		return
	var fade := _flash / FLASH
	draw_circle(_center, radius, Color("529eff", 0.24 * fade))
	draw_arc(_center, radius, 0, TAU, 96, Color(ICE_BLUE, fade), 8, true)
	draw_arc(_center, radius * (1.0 - pow(fade, 5)), 0, TAU, 96, Color(Color.WHITE, fade), 5, true)
	for points in _arcs:
		draw_polyline(points, Color("357fff", 0.55 * fade), 13, true)
		draw_polyline(points, Color(ICE_BLUE, fade), 5, true)
		draw_polyline(points, Color(Color.WHITE, fade), 2, true)
	if fade > 0.54:
		var bolt := _bolt(_center + Vector2(90, -900), _center, int(fade * 14))
		draw_polyline(bolt, Color("408fff", 0.5), 28, true)
		draw_polyline(bolt, ICE_BLUE, 13, true)
		draw_polyline(bolt, Color.WHITE, 6, true)
