extends "res://scripts/debug/ultimate.gd"

@export_group("Рывок-таран")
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

const WAVE_TIME := 0.36
var _remaining := 0.0
var _safe_left := 0.0
var _direction := Vector2.RIGHT
var _last_direction := Vector2.RIGHT
var _start: Vector2
var _end: Vector2
var _wave_left := 0.0
var _hit: Dictionary[int, int] = {}


func _init() -> void:
	title = "Таран"


func _step(delta: float, trigger: bool) -> void:
	var input := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if not input.is_zero_approx():
		_last_direction = input.normalized()
	_safe_left = maxf(0.0, _safe_left - delta)
	if trigger:
		_direction = _last_direction
		_remaining = duration
		_start = player.global_position
		_hit.clear()
		feedback.ram_sound(false)
	player.movement_locked = _remaining > 0.0
	player.invulnerable = player.movement_locked or _safe_left > 0.0
	if _wave_left > 0.0:
		_wave_left = maxf(0.0, _wave_left - delta)
		queue_redraw()
	if player.movement_locked:
		_advance(delta)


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
		_push(t, outward)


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
