extends Node2D

const GOLD := Color("f5c377")
const JADE := Color("71ffdd")
# Ломаные рун по сетке 3×3. Отдельный шрифт с футарком не нужен.
const SIGNS := ["7104", "0628", "17042", "06324", "04826", "60246", "17052", "6082", "2638", "17042", "0826", "60352"]

var _veil := ColorRect.new()
var _shade := ShaderMaterial.new()
var _hero: Node2D
var _level: int
var _count: int
var _animation: Tween
var _sparks := Node2D.new()
var _origin: Vector2
var _progress := 0.0

func _ready() -> void:
	_shade.shader = preload("res://resources/shader/rune_veil.gdshader")
	_veil.material = _shade
	_veil.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_veil.show_behind_parent = true
	add_child(_veil)
	add_child(_sparks)
	_sparks.draw.connect(_draw_sparks)
	get_viewport().size_changed.connect(_layout)

func slot(index: int, count: int) -> Vector2:
	if count == 1 or (count == 3 and index == 1):
		return Vector2(0, -117)
	return Vector2(-151 if index == 0 else 151, 34 if count == 3 else 0)

func _layout() -> void:
	if not is_visible_in_tree() or not is_instance_valid(_hero):
		return
	var view := get_viewport_rect().size
	position = _hero.get_global_transform_with_canvas().origin.round()
	scale = Vector2.ONE * minf(view.x / 640.0, view.y / 360.0)
	_veil.position = -position / scale
	_veil.size = view / scale
	_shade.set_shader_parameter("center", position / view)

func set_level(level: int) -> void:
	_level = level
	queue_redraw()

func open(hero: Node2D, count: int, queued: bool) -> void:
	_hero = hero
	_count = count
	_layout.call_deferred()
	_sparks.hide()
	if DisplayServer.get_name() == "headless":
		return
	_animation = create_tween().set_parallel().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	if not queued:
		_shade.set_shader_parameter("amount", 0.0)
		self_modulate.a = 0.0
	_animation.tween_property(_shade, "shader_parameter/amount", 1.0, 0.19)
	_animation.tween_property(self, "self_modulate:a", 1.0, 0.16)
	for button in get_children():
		if button is Button and button.visible:
			_animation.tween_property(button, "modulate:a", 1.0, 0.12).from(0.0)
			_animation.tween_property(button, "scale", Vector2.ONE, 0.16).from(Vector2.ONE * 0.84)

func absorb(chosen: Button, queued: bool) -> void:
	_animation.kill()
	_origin = chosen.position + chosen.pivot_offset
	_sparks.show()
	_animation = create_tween().set_parallel()
	for button in get_children():
		if button is Button and button.visible:
			_animation.tween_property(button, "modulate:a", 0.0, 0.09)
			if button == chosen:
				_animation.tween_property(button, "scale", Vector2.ONE * 0.5, 0.09)
	_animation.tween_method(_scatter, 0.0, 1.0, 0.27)
	if not queued:
		_animation.tween_property(self, "self_modulate:a", 0.0, 0.16).set_delay(0.11)
		_animation.tween_property(_shade, "shader_parameter/amount", 0.0, 0.16).set_delay(0.11)
	await _animation.finished

func _scatter(t: float) -> void:
	_progress = t
	_sparks.queue_redraw()

func _draw_sparks() -> void:
	# Детерминированный разлёт не расходует случайные числа следующего выбора.
	for i in 32:
		var t := clampf((_progress - (i % 5) * 0.04) / 0.84, 0.0, 1.0)
		var spread := Vector2.from_angle(i * 2.4) * (12 + i % 7 * 4)
		var point := _origin * (1.0 - t * t) + spread * sin(PI * t)
		var color := GOLD if i % 3 else JADE
		_sparks.draw_circle(point, 4, Color(color, 0.18))
		_sparks.draw_line(point, point + _origin.normalized() * (2 + 7 * t), color, 1.6, true)
	if _progress > 0.72:
		var pulse := (_progress - 0.72) / 0.28
		_sparks.draw_circle(Vector2.ZERO, 29 * pulse, Color(GOLD, 1.0 - pulse), false, 2, true)

func _draw() -> void:
	var zero := Vector2.ZERO
	draw_circle(zero, 109, Color("07161cbe"), false, 19, true)
	for r in [99, 119]:
		draw_circle(zero, r, Color(JADE, 0.13), false, 5, true)
		draw_circle(zero, r, Color(JADE, 0.85), false, 1, true)
	draw_circle(zero, 123, Color(GOLD, 0.7), false, 0.7, true)
	for i in 48:
		var angle := TAU * i / 48
		var axis := Vector2.from_angle(angle)
		if i % 6 == 0:
			draw_line(axis * 92, axis * 129, GOLD, 1, true)
			draw_line(axis * 94, axis.rotated(PI / 2) * 94, Color(JADE, 0.32), 0.9, true)
			draw_circle(axis * 123, 2.3, GOLD, true, -1, true)
			continue
		var points := PackedVector2Array()
		for digit in SIGNS[i % SIGNS.size()]:
			var n := int(digit)
			points.append(axis * (114 - floorf(n / 3.0) * 5) + axis.orthogonal() * (n % 3 - 1) * 3)
		draw_polyline(points, JADE if i % 3 else GOLD, 1.3, true)
	for i in _count:
		var target := slot(i, _count)
		draw_line(target.normalized() * 123, target, GOLD, 1.5, true)
	for side in [-1, 1]:
		draw_line(Vector2(side * 54, -163), Vector2(side * 113, -163), GOLD, 1, true)
		draw_circle(Vector2(side * 54, -163), 2, GOLD)
	_caption("УРОВЕНЬ  %d" % _level, -158, 14, GOLD)
	if _count == 1:
		_caption("Enter   •   Принять руну", 148, 12, Color("fff1d2"))
	else:
		_caption("Выберите руну", 144, 12, Color("fff1d2"))
		_caption("A / D   •   Выбор       Enter   •   Принять", 157, 10, Color("d6dfd8"))

func _caption(text: String, y: float, height: int, color: Color) -> void:
	var font := ThemeDB.fallback_font
	var at := Vector2(-160, y)
	draw_string_outline(font, at, text, HORIZONTAL_ALIGNMENT_CENTER, 320, height, 4, Color("081316"))
	draw_string(font, at, text, HORIZONTAL_ALIGNMENT_CENTER, 320, height, color)
