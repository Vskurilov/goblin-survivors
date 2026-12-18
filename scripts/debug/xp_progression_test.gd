extends SceneTree
## Godot --headless --path . --script res://scripts/debug/xp_progression_test.gd
## Проверка реальной сцены, включая очередь выбора карт и сигнал HUD.

var _failures := 0
var _signals := 0
var _progress := Vector3i.ZERO


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, message: String) -> void:
	if not ok:
		_failures += 1
		push_error(message)


func _run() -> void:
	# Проверяем и наследование меню в рабочей F6-сцене.
	var main := preload("res://scenes/debug/impact_test.tscn").instantiate()
	var player: Player = main.get_node("Scene/Player")
	var ui := main.get_node("LevelUpUI")
	player.leveled_up.connect(func(_p: Player): _signals += 1)
	player.xp_changed.connect(func(l: int, xp: int, cost: int): _progress = Vector3i(l, xp, cost))
	root.add_child(main)
	current_scene = main
	var first := player.level_cost(1)
	var second := player.level_cost(2)
	var third := player.level_cost(3)
	_check(first > 0 and _progress == Vector3i(1, 0, first), "Initial HUD")
	for l in range(1, 1001):
		_check(player.level_cost(l + 1) > player.level_cost(l), "Non-increasing XP at %d" % l)
	player.gain_xp(first - 1)
	_check(player.level == 1 and _signals == 0 and not paused, "Premature level")
	player.gain_xp(1)
	_check(_progress == Vector3i(2, 0, second) and paused, "Exact threshold")
	player.gain_xp(second + third + 1)
	_check(player.current_xp == first + second + third + 1, "Lifetime XP")
	_check(_progress == Vector3i(4, 1, player.level_cost(4)), "Overflow from merged gem")
	_check(_signals == 3 and ui._pending_levels == 2, "Queued rewards")
	for i in 3:
		_check(paused and ui.visible and not ui.current_choices.is_empty(), "Missing choice")
		ui.buttons[0].pressed.emit()
	_check(not paused and not ui.visible, "Pause after last choice")
	main.free()
	var custom: Player = preload("res://scenes/player.tscn").instantiate()
	custom.first_level_xp = 31
	custom.xp_per_level = 7
	custom.xp_ramp = 0
	root.add_child(custom)
	custom.gain_xp(69)
	_check(custom.level == 3 and custom.xp_to_next_lv == 45, "Inspector overrides")
	custom.free()
	print("XP progression: ", "PASS" if _failures == 0 else "FAIL")
	quit(int(_failures > 0))
