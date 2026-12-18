extends Node2D
## F6: вариант Main для сравнения с исходным видом. Ресурсы меняем только
## в копиях этого запуска; каждый тип сохраняет свою долю бюджета спавнера.

const ART := {
	"archer": preload("res://media/enemies/goblin_archer.png"),
	"mage": preload("res://media/enemies/goblin_shaman.png"),
	"trickster": preload("res://media/enemies/goblin_bomber.png"),
	"orc_brute": preload("res://media/enemies/black_orc.png"),
	"orc": preload("res://media/enemies/orc_brute.png"),
}
const BOLT := preload("res://media/enemies/mage_bolt.svg")
const ARROW := preload("res://media/enemies/archer_arrow.svg")
const ANIMATOR := preload("res://scripts/player_animator.gd")

## Гипотеза из game_design_core §6. У обычной сцены остаются HP из ресурсов.
@export var quick_kills := false
var _last_level_time := 0.0

func _ready() -> void:
	_setup_dwarf()
	_setup_enemies()
	_setup_hud()
	$Shots.child_entered_tree.connect(_order_projectiles)
	$Scene/Player.leveled_up.connect(_record_level)


func _record_level(player: Player) -> void:
	print("[бой %s] время %.1f с, интервал %.1f с, убийств %d" % [
		"B" if quick_kills else "A", player.survival_time,
		player.survival_time - _last_level_time, player.kills])
	_last_level_time = player.survival_time


func _setup_dwarf() -> void:
	var sprite: Sprite2D = $Scene/Player/Sprite2D
	sprite.texture = preload("res://media/hero/dwarf_atlas.png")
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	sprite.scale = Vector2(3, 3)
	sprite.offset = Vector2(5, -4)
	sprite.hframes = 6
	sprite.vframes = 6
	sprite.z_index = 2
	var hero_material := ShaderMaterial.new()
	hero_material.shader = preload("res://resources/shader/readability.gdshader")
	hero_material.set_shader_parameter("hero", true)
	sprite.material = hero_material
	var animator := ANIMATOR.new()
	animator.name = "PlayerAnimator"
	animator.add_animation_library(&"", preload("res://resources/hero/dwarf_animations.tres"))
	$Scene/Player.add_child(animator)


func _setup_enemies() -> void:
	# Общее для всех MultiMesh этой сцены тонирование из art/README_art.md §4.
	$Horde._material.shader = preload("res://resources/shader/readability.gdshader")
	var variants := {}
	var pool: Array[EnemyData] = []
	for source: EnemyData in $Spawner.enemy_pool:
		var kind := source.resource_path.get_file().get_basename()
		if not ART.has(kind) and not (quick_kills and kind == "goblin"):
			pool.append(source)
			continue
		if not variants.has(source):
			var data := source.duplicate() as EnemyData
			if quick_kills:
				if kind == "goblin":
					data.health = 2
				elif kind == "orc_brute":
					data.health = 4
			if ART.has(kind):
				data.texture = ART[kind]
				# В окне 1280×720 при zoom 1/3: один экранный пиксель на
				# тексель мелких фигур из старой ленты, два — у крупных орков.
				data.visual_scale = 3.0 if kind in ["orc", "orc_brute"] else 1.5
				data.pixel_art = true
			if kind == "mage" or kind == "archer":
				var ranged := source.behavior.duplicate() as RangedBehaviorData
				ranged.projectile_data = ranged.projectile_data.duplicate()
				ranged.projectile_data.texture = BOLT if kind == "mage" else ARROW
				data.behavior = ranged
			variants[source] = data
		pool.append(variants[source])
	$Spawner.enemy_pool = pool


func _order_projectiles(view: Node) -> void:
	if view is MultiMeshInstance2D and (view.texture == BOLT or view.texture == ARROW):
		view.z_index = 1


func _setup_hud() -> void:
	var hp: ProgressBar = $HUD/HealthBar
	# В Main тестовый запас здоровья — 13 цифр. Используем долю HP.
	hp.get_node("Label").hide()
	hp.show_percentage = true
	hp.add_theme_constant_override("outline_size", 2)
	hp.add_theme_color_override("font_outline_color", Color("171421"))
	hp.custom_minimum_size = Vector2(174, 13)
	hp.offset_left = -87
	hp.offset_right = 87
	hp.offset_top = -19
	hp.offset_bottom = -6
	for part in ["background", "fill"]:
		var style := StyleBoxFlat.new()
		style.bg_color = Color("28191e") if part == "background" else Color("af3242")
		style.set_corner_radius_all(3)
		hp.add_theme_stylebox_override(part, style)
	for label: Label in [$HUD/TimerLabel, $HUD/LevelLabel, $HUD/KillCountLabel]:
		label.add_theme_constant_override("outline_size", 3)
		label.add_theme_color_override("font_outline_color", Color("171421"))
	$HUD/TimerLabel.position += Vector2(6, 4)
	$HUD/LevelLabel.position += Vector2(-6, 4)
	$HUD/KillCountLabel.position.x -= 6
