extends SceneTree
## Сравнение масштаба на одном остановленном кадре Main. Запуск с отрисовкой:
## godot --fixed-fps 60 --script res://scripts/debug/camera_review.gd [-- dense]

const LEVELS := {"third": 1.0 / 3.0, "half": 0.5, "two_thirds": 2.0 / 3.0}

func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	if DisplayServer.get_name() == "headless":
		push_error("Для снимков нужна отрисовка.")
		quit(1)
		return
	var dense := "dense" in OS.get_cmdline_user_args()
	var preview := "preview" in OS.get_cmdline_user_args()
	var mode := "dense" if dense else "normal"
	if preview:
		mode = "preview_" + mode
	var folder := ProjectSettings.globalize_path("user://camera_review")
	if DirAccess.make_dir_recursive_absolute(folder) != OK:
		push_error("Не удалось создать " + folder)
		quit(1)
		return
	seed(7)
	var scene: PackedScene = load("res://scenes/debug/readability.tscn" if preview else "res://scenes/Main.tscn")
	var main := scene.instantiate()
	root.add_child(main)
	current_scene = main
	var player: Player = main.get_node("Scene/Player")
	var camera: GameCamera = player.get_node("Camera2D")
	var horde: Horde = main.get_node("Horde")
	var shots: Shots = main.get_node("Shots")
	camera.wheel_zoom = false
	main.get_node("LevelUpUI").upgrade_pool.clear()
	if dense:
		main.get_node("Spawner/Timer").stop()
		var pool: Array = main.get_node("Spawner").enemy_pool
		for i in 1000:
			var offset := Vector2.from_angle(randf() * TAU) * randf_range(150.0, 900.0)
			var enemy := horde.spawn(pool[i % pool.size()], player.global_position + offset)
			horde.set_health(enemy, 1.0e9)
	var seconds := 5 if dense else 45
	for tick in seconds * Engine.physics_ticks_per_second:
		await physics_frame
	await RenderingServer.frame_post_draw
	paused = true
	print("camera_review: ", folder, " ", mode, " enemies=", horde.alive_count(), " shots=", shots.alive_count())
	for key in LEVELS:
		camera.zoom = Vector2.ONE * LEVELS[key]
		camera.force_update_scroll()
		await RenderingServer.frame_post_draw
		var world := root.canvas_transform.affine_inverse() * root.get_visible_rect()
		var enemies := 0
		var projectiles := 0
		for t in horde.alive_rows():
			if world.has_point(horde.pos[t]):
				enemies += 1
		for shot in shots.alive_rows():
			if world.has_point(shots.pos[shot]):
				projectiles += 1
		print(key, " world=", world.size, " enemies=", enemies, " shots=", projectiles)
		var image := root.get_texture().get_image()
		if image.save_png(folder.path_join("%s_%s.png" % [mode, key])) != OK:
			push_error("Не удалось сохранить снимок " + key)
			quit(1)
			return
	quit()
