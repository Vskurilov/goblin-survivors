extends Node2D

## Указатель в координатах HUD. Оставляем место под счётчики и здоровье.
const FONT_SIZE := 12
const BACK := Color("151929")
var _text := ""
var _color: Color
var _direction: Vector2
var _width: float


func point_to(screen_pos: Vector2, xp: int, color: Color) -> void:
	var screen := get_viewport_rect()
	var direction := screen.get_center().direction_to(screen_pos)
	var text := "%d XP" % xp
	if text != _text or direction != _direction or color != _color:
		_text = text
		_direction = direction
		_color = color
		_width = ThemeDB.fallback_font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE).x
		queue_redraw()
	var half := screen.size * 0.5
	var margin := Vector2(_width * 0.5 + 29.0, 52.0 if direction.y < 0 else 88.0)
	var space := (half - margin).max(Vector2.ONE)
	var ratio := direction.abs() / space
	position = (screen.get_center() + direction / maxf(ratio.x, ratio.y)).round()


func _tip() -> Vector2:
	return _direction * (23.0 + _width * 0.5 * absf(_direction.x))


func bounds() -> Rect2:
	var size := Vector2(_width + 20.0, 20.0)
	return Rect2(position - size * 0.5, size).expand(position + _tip()).grow(3.0)


func avoid_overlap(other: Rect2) -> void:
	var own := bounds()
	if not own.intersects(other):
		return
	# Даже при одинаковом направлении обе подписи должны читаться.
	if other.get_center().y < get_viewport_rect().get_center().y:
		position.y += ceilf(other.end.y - own.position.y)
	else:
		position.y -= ceilf(own.end.y - other.position.y)


func _draw() -> void:
	if _text.is_empty():
		return
	var half := _width * 0.5
	var tip := _tip()
	var base := tip - _direction * 10.0
	var side := _direction.orthogonal() * 6.0
	draw_colored_polygon(PackedVector2Array([tip, base + side, base - side]), _color)
	draw_line(Vector2(-half, 0), Vector2(half, 0), BACK, 20.0)
	for x in [-half, half]:
		draw_circle(Vector2(x, 0), 10.0, BACK)
	draw_string(ThemeDB.fallback_font, Vector2(-half, 4), _text,
			HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE, _color)
