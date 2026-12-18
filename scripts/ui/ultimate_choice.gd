extends CanvasLayer
## Выбор на один забег. Перезагрузка сцены снова открывает меню.

const GOLD := Color("f5c377")
const TEXT := Color("f7ead4")
const MUTED := Color("b4c6cf")
@onready var panel: Node2D = $Panel
@onready var buttons: Array[Button] = [$Panel/Ram, $Panel/Wrath]
@onready var ram := $"../Ultimate"
@onready var wrath := $"../AncestralWrath"
@onready var hud: CanvasLayer = $"../HUD"


func _ready() -> void:
	get_tree().paused = true
	hud.hide()
	ram.equip(false)
	wrath.equip(false)
	get_viewport().size_changed.connect(_layout)
	_layout()
	panel.draw.connect(_draw_panel)
	for i in buttons.size():
		var button := buttons[i]
		for state in ["normal", "hover", "pressed", "hover_pressed", "focus"]:
			button.add_theme_stylebox_override(state, StyleBoxEmpty.new())
		button.draw.connect(_draw_card.bind(i))
		button.mouse_entered.connect(button.grab_focus)
		button.focus_entered.connect(button.queue_redraw)
		button.focus_exited.connect(button.queue_redraw)
		button.pressed.connect(_choose.bind(i))
	buttons[0].grab_focus()


func _layout() -> void:
	var view := get_viewport().get_visible_rect().size
	panel.position = (view * 0.5).round()
	panel.scale = Vector2.ONE * minf(view.x / 550.0, view.y / 360.0)


func _input(event: InputEvent) -> void:
	if not visible or not event.is_pressed() or event.is_echo():
		return
	if event.is_action_pressed("move_left") or event.is_action_pressed("ui_left"):
		buttons[0].grab_focus()
	elif event.is_action_pressed("move_right") or event.is_action_pressed("ui_right"):
		buttons[1].grab_focus()
	else:
		return
	get_viewport().set_input_as_handled()


func _choose(index: int) -> void:
	if not visible:
		return
	ram.equip(index == 0)
	wrath.equip(index == 1)
	hide()
	set_process_input(false)
	hud.show()
	get_tree().paused = false


func _caption(item: CanvasItem, at: Vector2, width: float, text: String, height: int, color: Color) -> void:
	item.draw_string(ThemeDB.fallback_font, at, text, HORIZONTAL_ALIGNMENT_CENTER, width, height, color)


func _draw_panel() -> void:
	_caption(panel, Vector2(-260, -145), 520, "ВЫБЕРИТЕ УЛЬТИМЕЙТ", 21, GOLD)
	_caption(panel, Vector2(-260, -120), 520, "Одна способность на весь забег", 12, TEXT)
	_caption(panel, Vector2(-260, 139), 520, "A / D   •   Выбор        Enter   •   Начать бой", 13, TEXT)
	_caption(panel, Vector2(-260, 159), 520, "В бою нажмите пробел", 11, MUTED)


func _draw_card(i: int) -> void:
	var card := buttons[i]
	var selected := card.has_focus()
	var ink: Color = ram.accent if i == 0 else wrath.accent
	var frame := PackedVector2Array([Vector2(12, 0), Vector2(218, 0), Vector2(230, 12),
		Vector2(230, 198), Vector2(218, 210), Vector2(12, 210), Vector2(0, 198), Vector2(0, 12)])
	card.draw_colored_polygon(frame, Color("0a141e").lerp(ink, 0.13 if selected else 0.025))
	frame.append(frame[0])
	card.draw_polyline(frame, ink if selected else Color(ink, 0.45), 2 if selected else 1, true)
	var center := Vector2(115, 49)
	card.draw_circle(center, 33, Color("09141e"))
	card.draw_arc(center, 33, 0, TAU, 48, ink, 1.5, true)
	for j in 16:
		var axis := Vector2.from_angle(j * TAU / 16)
		card.draw_line(center + axis * 35, center + axis * (40 if j % 4 == 0 else 37), ink, 1, true)
	if i == 0:
		for x in [-12, 2]:
			var tip := center + Vector2(x, 0)
			card.draw_polyline(PackedVector2Array([tip + Vector2(-6, -15), tip + Vector2(12, 0),
				tip + Vector2(-6, 15)]), ink, 5, true)
	else:
		card.draw_colored_polygon(PackedVector2Array([Vector2(116, 26), Vector2(99, 53),
			Vector2(113, 53), Vector2(106, 73), Vector2(131, 43), Vector2(117, 43), Vector2(129, 26)]), ink)
	_caption(card, Vector2(0, 110), 230, card.accessibility_name, 18, ink)
	var line1 := "Прорыв сквозь орду" if i == 0 else "Удар молнией вокруг героя"
	var line2 := "Неуязвимость и ударная волна" if i == 0 else "Замедление и отбрасывание"
	_caption(card, Vector2(0, 134), 230, line1, 12, TEXT)
	_caption(card, Vector2(0, 152), 230, line2, 12, TEXT)
	card.draw_line(Vector2(32, 167), Vector2(198, 167), Color(ink, 0.45), 1)
	var seconds: float = ram.cooldown if i == 0 else wrath.cooldown
	_caption(card, Vector2(0, 191), 230, "Перезарядка  •  %d с" % seconds, 12, MUTED)
