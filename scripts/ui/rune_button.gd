extends Button

const GOLD := Color("f5c377")
const JADE := Color("83ffdf")
const CENTER := Vector2(94, 31)
var _symbol := TextureRect.new()
var _lines: PackedStringArray
var _columns := 1
var _focus_tween: Tween
var _light := 0.0:
	set(value):
		_light = value
		queue_redraw()

func _ready() -> void:
	flat = true
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	for state in ["normal", "hover", "pressed", "hover_pressed", "focus"]:
		add_theme_stylebox_override(state, StyleBoxEmpty.new())
	_symbol.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_symbol.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_symbol.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_symbol.size = Vector2(29, 29)
	_symbol.position = CENTER - _symbol.size * 0.5
	var ink := ShaderMaterial.new()
	ink.shader = preload("res://resources/shader/rune_icon.gdshader")
	_symbol.material = ink
	add_child(_symbol)
	focus_entered.connect(_highlight.bind(1.0))
	focus_exited.connect(_highlight.bind(0.0))

func _highlight(value: float) -> void:
	if _focus_tween:
		_focus_tween.kill()
	_focus_tween = create_tween()
	_focus_tween.tween_property(self, "_light", value, 0.085)

func prepare(offer: UpgradeData, player: Node, slot: Vector2) -> void:
	_symbol.texture = offer.icon
	accessibility_name = offer.get_card_text(player)
	_lines = accessibility_name.split("\n")
	# Грант называет оружие в заголовке; численный бафф уже содержит его в строке стата.
	var parts := _lines[0].split(" → ", true, 1)
	if parts.size() == 2:
		_lines[0] = parts[0]
		if _lines.size() == 1:
			_lines.append(parts[1])
	_columns = 2 if slot.y < 0 and _lines.size() > 3 else 1
	var rows := ceili(float(_lines.size() - 1) / _columns)
	size = Vector2(188, 87 + 14 * rows)
	pivot_offset = CENTER
	position = slot - CENTER
	queue_redraw()

func _has_point(point: Vector2) -> bool:
	return point.distance_to(CENTER) <= 33 or _plate_rect().has_point(point)

func _plate_rect() -> Rect2:
	var extra := 70 if _columns == 2 else 0
	return Rect2(-extra, 60, size.x + extra * 2, size.y - 60)

func _draw() -> void:
	if _lines.is_empty():
		return
	var metal := Color("aa8658").lerp(GOLD, _light)
	var glow := Color("448e85").lerp(JADE, _light)
	var font := get_theme_default_font()
	var h := size.y
	var bounds := _plate_rect()
	var left := bounds.position.x
	var right := bounds.end.x
	var plate := PackedVector2Array([
		Vector2(left, 69), Vector2(left + 9, 60), Vector2(right - 9, 60), Vector2(right, 69),
		Vector2(right, h - 9), Vector2(right - 9, h), Vector2(left + 9, h), Vector2(left, h - 9)])
	draw_colored_polygon(plate, Color("0b141af7").lerp(Color("103334"), _light))
	plate.append(plate[0])
	draw_polyline(plate, metal, 1.2, true)
	for side in [-1, 1]:
		var x: float = CENTER.x + side * (bounds.size.x / 2 - 8)
		draw_line(Vector2(x, 71), Vector2(x, h - 11), glow, 1.5, true)
	if _columns == 2:
		draw_line(Vector2(94, 82), Vector2(94, h - 7), metal, 0.8, true)
	for i in _lines.size():
		var line := _lines[i]
		var height := 13 if i == 0 else 11
		var width := font.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, height).x
		var columns := 1 if i == 0 else _columns
		var cell := (bounds.size.x - 16) / columns
		var fit := minf(1, (cell - 8) / maxf(width, 1))
		var x := CENTER.x + ((i - 1) % columns - (columns - 1) * 0.5) * cell
		var row := ceili(float(i) / columns)
		draw_set_transform(Vector2(x, 77 + 14 * row), 0, Vector2(fit, 1))
		draw_string(font, Vector2(-width * 0.5, 0), line, HORIZONTAL_ALIGNMENT_LEFT, -1, height,
			Color("fff0cb") if i == 0 else Color("a4f6df"))
	draw_set_transform(Vector2.ZERO)
	for i in 5:
		draw_circle(CENTER, 31 + i * 2, Color(glow, 0.025 + 0.065 * _light))
	var rim := PackedVector2Array()
	for i in 8:
		rim.append(CENTER + Vector2.from_angle(PI * i / 4) * 31)
	draw_colored_polygon(rim, Color("0a141b"))
	rim.append(rim[0])
	draw_polyline(rim, metal, 2, true)
	draw_circle(CENTER, 23, Color("172431").lerp(Color("146057"), _light), true, -1, true)
	draw_circle(CENTER, 23, glow, false, 1.4, true)
	for i in 4:
		var axis := Vector2.from_angle(PI * i / 2)
		var tip := CENTER + axis * 30
		var cross := axis.orthogonal() * 3
		draw_colored_polygon([tip + axis * 5, tip + cross, tip - axis * 5, tip - cross], glow)
	if not _symbol.texture:
		draw_polyline([CENTER + Vector2(-8, -8), CENTER + Vector2(0, 10), CENTER + Vector2(8, -8), CENTER], GOLD, 2, true)
