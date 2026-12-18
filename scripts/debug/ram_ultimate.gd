extends Node2D
## Единственный экипированный ультимейт в прототипе. Пробел — таран.

@export_group("Рывок-таран")
## От нажатия до следующего применения, без учёта пауз.
@export_range(1, 180, 1, "suffix:с") var cooldown := 45.0
## Длина прорыва на свободном поле.
@export_range(100, 1500, 10, "suffix:px") var distance := 660.0
## Время движения в выбранном направлении.
@export_range(0.1, 1.0, 0.01, "suffix:с") var duration := 0.34
## Полуширина коридора без учёта радиуса тела противника.
@export_range(20, 200, 5, "suffix:px") var path_radius := 85.0
## Один удар за проход по каждому врагу.
@export_range(0, 100, 1) var path_damage := 12.0
## Дополнительная защита от урона и новых эффектов после остановки.
@export_range(0, 2, 0.05, "suffix:с") var exit_protection := 0.45

@export_group("Ударная волна")
## Радиус удара при завершении рывка или столкновении с препятствием.
@export_range(50, 550, 5, "suffix:px") var wave_radius := 235.0
## Волна может повторно задеть пережившего таран врага.
@export_range(0, 100, 1) var wave_damage := 10.0
## Дальность отбрасывания выживших. Крупные цели смещаются меньше.
@export_range(0, 400, 5, "suffix:px") var knockback := 185.0

const GOLD := Color("ffcd69")
const JADE := Color("71ffdd")
const WAVE_TIME := 0.36
const PUSH_TIME := 0.2

@onready var player: Player = $"../Scene/Player"
@onready var horde: Horde = $"../Horde"
@onready var meadow := $"../Meadow"
@onready var status: Label = $"../HUD/UltimateStatus"
@onready var feedback := $"../ImpactFeedback"

var cooldown_left := 0.0
var _remaining := 0.0
var _safe_left := 0.0
var _direction := Vector2.RIGHT
var _last_direction := Vector2.RIGHT
var _start: Vector2
var _end: Vector2
var _wave_left := 0.0
var _hit: Dictionary[int, int] = {}
class Push:
	var generation: int
	var displacement: Vector2
	var remaining := PUSH_TIME

var _pushes: Dictionary[int, Push] = {}


func _ready() -> void:
	# После обновления препятствий, до атак и снимка координат Horde.
	process_physics_priority = -4
	_status()


func _physics_process(delta: float) -> void:
	if player.is_dead:
		return
	var input := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if not input.is_zero_approx():
		_last_direction = input.normalized()
	var previous := ceili(cooldown_left)
	cooldown_left = maxf(0.0, cooldown_left - delta)
	_safe_left = maxf(0.0, _safe_left - delta)
	if Input.is_action_just_pressed("ultimate") and cooldown_left <= 0.0 and _remaining <= 0.0:
		_direction = _last_direction
		_remaining = duration
		_start = player.global_position
		cooldown_left = cooldown
		_hit.clear()
		feedback.ram_sound(false)
	if previous != ceili(cooldown_left):
		_status()
	player.movement_locked = _remaining > 0.0
	player.invulnerable = player.movement_locked or _safe_left > 0.0
	if _wave_left > 0.0:
		_wave_left = maxf(0.0, _wave_left - delta)
		queue_redraw()
	if player.movement_locked:
		_advance(delta)
	if not _pushes.is_empty():
		_push_survivors(delta)


func _advance(delta: float) -> void:
	var before := player.global_position
	var length := distance * minf(delta, _remaining) / duration
	# Останавливаемся при первом контакте: не огибаем ствол на большой скорости.
	var steps := ceili(length / 12.0)
	var step := _direction * (length / steps)
	_end = before
	for i in steps:
		var next: Vector2 = meadow.move_body(_end, step, player.body_radius)
		if next.distance_squared_to(_end + step) > 0.001:
			_remaining = 0.0
			break
		_end = next
	player.global_position = _end
	player.velocity = (_end - before) / delta
	_strike(before, _end, false)
	_remaining = maxf(0.0, _remaining - delta)
	if _remaining <= 0.000001:
		_remaining = 0.0
		_safe_left = exit_protection
		_wave_left = WAVE_TIME
		_strike(_end, _end, true)
		_hit.clear()
		feedback.ram_sound(true)
	queue_redraw()


func _strike(a: Vector2, b: Vector2, wave: bool) -> void:
	# Сегмент покрывает весь шаг даже при низкой частоте физики.
	var radius := wave_radius if wave else path_radius
	var damage := wave_damage if wave else path_damage
	var bounds := Rect2(a, Vector2.ZERO).expand(b).grow(radius)
	for t in horde.alive_rows():
		var pos := horde.pos[t]
		var data := horde.data_of(t)
		if not bounds.grow(data.body_radius + 0.01).has_point(pos):
			continue
		var center := b if a == b else Geometry2D.get_closest_point_to_segment(pos, a, b)
		var reach := radius + data.body_radius
		if pos.distance_squared_to(center) > reach * reach:
			continue
		var gen := horde.generation(t)
		if not wave:
			if _hit.get(t, -1) == gen:
				continue
			_hit[t] = gen
		if damage > 0.0:
			horde.hurt(t, damage)
		if horde.is_dead(t) or knockback <= 0.0:
			continue
		var outward := (pos - center).normalized()
		if not wave:
			var side := _direction.orthogonal()
			outward = side if side.dot(pos - a) >= 0.0 else -side
		elif outward.is_zero_approx():
			outward = _direction
		var push := Push.new()
		push.generation = gen
		push.displacement = outward * knockback * clampf(10.0 / maxf(data.mass, 1.0), 0.4, 1.0)
		_pushes[t] = push


func _push_survivors(delta: float) -> void:
	for t: int in _pushes.keys():
		var push := _pushes[t]
		if horde.is_same(t, push.generation) and not horde.is_dead(t):
			var old := push.remaining / PUSH_TIME
			push.remaining = maxf(0.0, push.remaining - delta)
			var left := push.remaining / PUSH_TIME
			var motion := push.displacement * (old * old - left * left)
			horde.pos[t] = meadow.move_body(horde.pos[t], motion, horde.data_of(t).body_radius)
			if left > 0.0:
				continue
		_pushes.erase(t)


func _status() -> void:
	status.text = "[Пробел]  Таран  •  " + ("Готов" if cooldown_left <= 0 else "%d с" % ceili(cooldown_left))
	status.modulate = GOLD if cooldown_left <= 0 else Color("cccdd4")


func _draw() -> void:
	if _remaining <= 0.0 and _wave_left <= 0.0:
		return
	var fade := 1.0 if _remaining > 0 else _wave_left / WAVE_TIME
	var side := _direction.orthogonal()
	draw_line(_start, _end, Color(JADE, 0.16 * fade), path_radius * 2.0)
	for sign_side in [-1, 1]:
		var edge: Vector2 = side * path_radius * sign_side
		draw_line(_start + edge, _end + edge, Color(GOLD, fade), 5, true)
	if _remaining > 0:
		var angle := _direction.angle()
		draw_arc(_end, path_radius, angle - PI / 2, angle + PI / 2, 32, GOLD, 12, true)
		draw_arc(_end, path_radius - 14, angle - 1.2, angle + 1.2, 32, JADE, 6, true)
	else:
		var r := wave_radius * (1.0 - fade * fade * fade)
		draw_circle(_end, r, Color(GOLD, 0.24 * fade))
		draw_arc(_end, r, 0, TAU, 64, Color(GOLD, fade), 12 * fade + 1, true)
		draw_arc(_end, r * 0.84, 0, TAU, 64, Color(JADE, fade), 5, true)
		for i in 16:
			var ray := Vector2.from_angle(i * TAU / 16)
			draw_line(_end + ray * r, _end + ray * (r + 50 * fade), Color(GOLD, fade), 5, true)
