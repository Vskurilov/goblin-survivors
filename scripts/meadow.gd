extends Node2D
## Окружение на бесконечном поле. Координаты участка и зерно забега полностью
## определяют его содержимое, поэтому пройденные участки можно забывать.

const ATLAS := preload("res://media/environment/meadow.png")
const TILE := 96
const CHUNK := 1200
const MARGIN := 300
const CELL := 192.0
const BODY_MARGIN := 64.0
# Между спрайтами оставляем как минимум одну ячейку карты перекрытий.
const DEPTH_CELL := 12
enum Kind { FLOWER, TREE, COLUMN, PUDDLE, STUMP, ROCK }
# Половина видимого размера в пикселях атласа, без прозрачных полей.
const EXTENTS := [Vector2(21, 12), Vector2(43, 48), Vector2(36, 43), Vector2(46, 22),
	Vector2(24, 17), Vector2(24, 16)]

@export_group("Окружение")
## 0 — случайная карта при каждом запуске. Задайте число, чтобы повторять расположение.
@export_range(0, 2147483647) var map_seed := 0
## Среднее количество групп цветов на участке 1200 × 1200.
@export_range(0, 24, 0.1) var flowers := 9.0
## Среднее количество деревьев на участке.
@export_range(0, 8, 0.1) var trees := 2.0
## Среднее количество колонн на участке.
@export_range(0, 8, 0.1) var columns := 1.2
## Среднее количество луж на участке.
@export_range(0, 8, 0.1) var puddles := 1.5
## Мелкие пеньки без столкновений.
@export_range(0, 12, 0.1) var stumps := 2.0
## Группы мелких камней без столкновений.
@export_range(0, 16, 0.1) var rocks := 3.0
## Скрывать за деревьями и колоннами персонажей, снаряды и гемы выше основания.
@export var depth_enabled := true

@export_group("Препятствия")
## Стволы и основания колонн преграждают путь герою и врагам.
@export var collisions_enabled := true
## Радиус ствола в пикселях спрайта, до масштабирования.
@export_range(5, 25, 1, "suffix:px") var trunk_radius := 13.0
## Радиус основания колонны в пикселях спрайта, до масштабирования.
@export_range(5, 25, 1, "suffix:px") var column_radius := 18.0
## Показывать границы твёрдых объектов во время игры.
@export var show_collisions := false

var _seed: int
var _start: Vector2
var _bounds := Rect2i()
var _chunks: Dictionary[Vector2i, Array] = {}
# x, y — центр, z — радиус. В ячейку входят и соседние препятствия с запасом на тело.
var _obstacles := PackedVector3Array()
var _cells: Dictionary[Vector2i, Array] = {}
var _depth_texture: ImageTexture
var _depth_materials: Array[ShaderMaterial] = []
var _sprite_material: ShaderMaterial


func _ready() -> void:
	process_physics_priority = -5
	if depth_enabled and DisplayServer.get_name() != "headless":
		_depth_texture = ImageTexture.new()
		# В тестовых сценах корень заменяет шейдеры героя и орды в _ready.
		get_parent().ready.connect(_setup_depth, CONNECT_ONE_SHOT)
	_start = $"../Scene/Player".global_position
	_seed = map_seed
	if _seed == 0:
		var rng := RandomNumberGenerator.new()
		rng.randomize()
		_seed = rng.randi()
	_refresh()


func _setup_depth() -> void:
	_bind_depth($"../Scene/Player/Sprite2D".material)
	_sprite_material = ShaderMaterial.new()
	_sprite_material.shader = preload("res://resources/shader/meadow_sprite.gdshader")
	_bind_depth(_sprite_material)
	for container in [$"../Horde", $"../Shots", $"../Gems"]:
		container.child_entered_tree.connect(_bind_view)
		for child in container.get_children():
			_bind_view(child)


func _bind_view(view: Node) -> void:
	if view is MultiMeshInstance2D:
		if view.material == null:
			view.material = _sprite_material
		elif view.material is ShaderMaterial:
			_bind_depth(view.material)


func _bind_depth(mat: ShaderMaterial) -> void:
	if mat == null or _depth_materials.has(mat):
		return
	_depth_materials.append(mat)
	mat.set_shader_parameter("meadow_cells", _depth_texture)
	mat.set_shader_parameter("meadow_atlas", ATLAS)
	mat.set_shader_parameter("meadow_origin", Vector2(_bounds.position * CHUNK))
	mat.set_shader_parameter("meadow_cell_size", float(DEPTH_CELL))
	mat.set_shader_parameter("meadow_chunk_size", float(CHUNK))


func _physics_process(_delta: float) -> void:
	_refresh()


func _refresh() -> void:
	var view := get_canvas_transform().affine_inverse() * get_viewport_rect()
	var area := view.grow(MARGIN)
	var first := Vector2i((area.position / CHUNK).floor())
	var end := Vector2i((area.end / CHUNK).ceil())
	var bounds := Rect2i(first, end - first)
	if bounds == _bounds:
		return
	_bounds = bounds
	for coord: Vector2i in _chunks.keys():
		if not bounds.has_point(coord):
			_chunks.erase(coord)
	for y in range(first.y, end.y):
		for x in range(first.x, end.x):
			var coord := Vector2i(x, y)
			if not _chunks.has(coord):
				_chunks[coord] = _generate(coord)
	_index_obstacles()
	queue_redraw()


func _generate(coord: Vector2i) -> Array:
	var rng := RandomNumberGenerator.new()
	rng.seed = hash([_seed, coord])
	var origin := Vector2(coord * CHUNK)
	var placements: Array[Rect2] = []
	var occupied: Array[Rect2] = []
	var density := [flowers, trees, columns, puddles, stumps, rocks]
	# Сначала крупные объекты, затем цветы в просветах.
	for kind in [Kind.TREE, Kind.COLUMN, Kind.PUDDLE, Kind.FLOWER, Kind.STUMP, Kind.ROCK]:
		var count := floori(density[kind] + rng.randf())
		for i in count:
			var unit := 3 if kind == Kind.FLOWER or rng.randf() < 0.65 else 2
			var half: Vector2 = EXTENTS[kind] * unit + Vector2.ONE * (DEPTH_CELL * 0.5)
			for attempt in 12:
				var at := origin + Vector2(rng.randf_range(half.x, CHUNK - half.x),
						rng.randf_range(half.y, CHUNK - half.y)).round()
				var footprint := Rect2(at - half, half * 2)
				if footprint.grow(110).has_point(_start) or _overlaps(occupied, footprint):
					continue
				occupied.append(footprint)
				var size := Vector2.ONE * (TILE * unit)
				var source := Vector2(rng.randi_range(0, 3), kind) * TILE
				placements.append(Rect2(at - size * 0.5, size))
				placements.append(Rect2(source, Vector2.ONE * TILE))
				break
	return placements


func _overlaps(occupied: Array[Rect2], footprint: Rect2) -> bool:
	for other in occupied:
		if footprint.intersects(other):
			return true
	return false


func _index_obstacles() -> void:
	_cells.clear()
	_obstacles.clear()
	var depth: Image
	var origin := Vector2(_bounds.position * CHUNK)
	if _depth_texture:
		var size := _bounds.size * ceili(float(CHUNK) / DEPTH_CELL)
		depth = Image.create(size.x, size.y, false, Image.FORMAT_RGBAH)
	for placements in _chunks.values():
		for i in range(0, placements.size(), 2):
			var source: Rect2 = placements[i + 1]
			var kind := roundi(source.position.y / TILE)
			if kind != Kind.TREE and kind != Kind.COLUMN:
				continue
			var rect: Rect2 = placements[i]
			var unit := rect.size.x / TILE
			var center := rect.get_center() + Vector2.DOWN * unit * (23 if kind == Kind.TREE else 18)
			var radius := unit * (trunk_radius if kind == Kind.TREE else column_radius)
			var obstacle := Vector3(center.x, center.y, radius)
			_obstacles.append(obstacle)
			if depth:
				# Координаты внутри участка точно представимы в half даже далеко от старта.
				var local := center.posmod(CHUNK)
				var frame := kind * 4 + source.position.x / TILE
				var extent: Vector2 = EXTENTS[kind] * unit
				var pos := rect.get_center() - origin
				var first := Vector2i(((pos - extent) / DEPTH_CELL).floor())
				var end := Vector2i(((pos + extent) / DEPTH_CELL).ceil())
				depth.fill_rect(Rect2i(first, end - first), Color(local.x, local.y, frame, unit))
			var margin := Vector2.ONE * (radius + BODY_MARGIN)
			var lo := Vector2i(((center - margin) / CELL).floor())
			var hi := Vector2i(((center + margin) / CELL).floor())
			for y in range(lo.y, hi.y + 1):
				for x in range(lo.x, hi.x + 1):
					var cell := Vector2i(x, y)
					if not _cells.has(cell):
						_cells[cell] = []
					_cells[cell].append(obstacle)
	if depth:
		# Обновление только при смене участков, без сортировки тысяч строк Horde.
		if _depth_texture.get_size() == Vector2(depth.get_size()):
			_depth_texture.update(depth)
		else:
			_depth_texture.set_image(depth)
		for mat in _depth_materials:
			mat.set_shader_parameter("meadow_origin", origin)


## Большой шаг разбиваем, чтобы ускоренный боец не проскочил сквозь ствол.
func move_body(at: Vector2, motion: Vector2, radius: float, enemy := false) -> Vector2:
	if not collisions_enabled:
		return at + motion
	if motion.length_squared() <= 400.0:
		return _slide(at, motion, radius, enemy)
	var steps := ceili(motion.length() / 20.0)
	var step := motion / steps
	for i in steps:
		at = _slide(at, step, radius, enemy)
	return at


func _slide(at: Vector2, motion: Vector2, radius: float, enemy: bool) -> Vector2:
	var to := at + motion
	var cell := Vector2i((to / CELL).floor())
	if radius <= BODY_MARGIN and not _cells.has(cell):
		return to
	var candidates: Variant = _obstacles
	if radius <= BODY_MARGIN:
		candidates = _cells[cell]
	for obstacle: Vector3 in candidates:
		var center := Vector2(obstacle.x, obstacle.y)
		var offset := to - center
		var clearance := radius + obstacle.z
		if offset.length_squared() >= clearance * clearance:
			continue
		var normal := offset.normalized() if not offset.is_zero_approx() else Vector2.RIGHT
		# При лобовом подходе враг обходит круг по касательной вместо бега на месте.
		if enemy and motion.dot(normal) < 0.0:
			var tangent := normal.orthogonal()
			var side := motion.dot(tangent)
			var extra := motion.length() * 0.65 - absf(side)
			if extra > 0.0:
				normal = (normal * clearance + tangent * (extra if side >= 0 else -extra)).normalized()
		to = center + normal * clearance
	return to


func _draw() -> void:
	for placements in _chunks.values():
		for i in range(0, placements.size(), 2):
			draw_texture_rect_region(ATLAS, placements[i], placements[i + 1])
	if show_collisions and collisions_enabled:
		for obstacle in _obstacles:
			draw_arc(Vector2(obstacle.x, obstacle.y), obstacle.z, 0, TAU, 40, Color.ORANGE_RED, 3.0)
