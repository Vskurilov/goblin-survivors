extends Node2D
class_name Gems

## Гемы опыта (срез С7 плана орды). Гем — строка в массивах, а не узел: в кадре
## смерти выпадение не создаёт узлов, а все гемы рисуются одним MultiMesh.
## Магнит и подбор — по расстоянию до игрока, без Area2D.
## Ход гема тот же, что был с физикой. Касание ищется в конце шага, после скриптов,
## как его искал шаг физики; подбор и магнит срабатывают в начале следующего шага,
## раньше всех узлов, как раньше приходили сигналы area_entered.
## Вид гема задаёт его сцена (EnemyData.gem_scene), в игру она не попадает.
## Узел стоит в начале координат: позиции гемов — мировые.

const MAX_ON_MAP: int = 300
const MERGE_TARGET := 250
const STRIDE := 12 # 8 чисел трансформации и RGBA.
const TIERS := [1, 5, 10, 25, 50, 100]
const COLORS := [Color("22baff"), Color("38e878"), Color("ffdf35"),
		Color("ff9028"), Color("ff414b"), Color("c367ff")]
const POINTER_XP := 50
const ATTRACT_ACCELERATION: float = 1500.0
## Гем летит быстрее игрока.
const ATTRACT_MAX_SPEED: float = 900.0

# Что нашёл конец прошлого шага.
const FOUND_NONE: int = 0
const FOUND_MAGNET: int = 1
const FOUND_PICKUP: int = 2

# Строка i — экземпляр i в MultiMesh.
var _pos := PackedVector2Array()
var _xp := PackedInt64Array()
# Скорость полёта к игроку. Меньше нуля — магнит гем ещё не взял.
# float64, как было поле гема: иначе путь гема разойдётся с прежним.
var _speed := PackedFloat64Array()
var _found := PackedByteArray()

var _player: Player
var _look: PackedScene
var _other_look_warned: bool = false
var _radius: float = 10.0
var _extent: float
var _multimesh: MultiMesh
var _buffer := PackedFloat32Array()
var _upload_queued: bool = false
const GemPointer := preload("res://scripts/ui/gem_pointer.gd")
@onready var _pointer := GemPointer.new()
@onready var _second_pointer := GemPointer.new()


func _enter_tree() -> void:
	add_to_group(&"gems")
	# Раньше всех узлов шага: так приходили сигналы областей игрока.
	get_tree().physics_frame.connect(_apply_found)


func _exit_tree() -> void:
	# При рестарте до удаления старой сцены возможен ещё один шаг физики.
	get_tree().physics_frame.disconnect(_apply_found)


func _ready() -> void:
	# Позже всех узлов: гемы летят за уже сдвинутым игроком, касание — по итогу шага.
	process_physics_priority = 1000
	_player = get_tree().get_first_node_in_group(&"player") as Player
	var layer := CanvasLayer.new()
	add_child(layer)
	layer.add_child(_pointer)
	layer.add_child(_second_pointer)


## Сначала освобождаем место, чтобы свежий гем всегда выпал на месте гибели.
func drop(scene: PackedScene, xp: int, at: Vector2) -> void:
	if not _ensure_look(scene):
		return
	if count() >= MAX_ON_MAP:
		_merge(at)
	var i := _pos.size()
	_pos.append(at)
	_xp.append(xp)
	_speed.append(-1.0)
	_found.append(FOUND_NONE)
	_write_row(i)
	_queue_upload()


func count() -> int:
	return _pos.size()


func xp_on_map() -> int:
	var total := 0
	for xp in _xp:
		total += xp
	return total


func _tier(xp: int) -> int:
	for t in range(TIERS.size() - 1, 0, -1):
		if xp >= TIERS[t]:
			return t
	return 0


func _write_row(i: int) -> void:
	var tier := _tier(_xp[i])
	var color: Color = COLORS[tier]
	var base := i * STRIDE
	_buffer[base] = 1.0 + tier * 0.1
	_buffer[base + 5] = _buffer[base]
	_buffer[base + 3] = _pos[i].x
	_buffer[base + 7] = _pos[i].y
	_buffer[base + 8] = color.r
	_buffer[base + 9] = color.g
	_buffer[base + 10] = color.b
	_buffer[base + 11] = 1.0


## За экраном и в кадре объединяем отдельно. Летящие гемы оставляем
## магниту; если летят все, объединяем их с сохранением полёта.
func _merge(at: Vector2) -> void:
	var target := _player.global_position if is_instance_valid(_player) else at
	var camera := get_canvas_transform()
	var zoom := camera.get_scale().abs()
	var screen := get_viewport_rect().grow(_extent * maxf(zoom.x, zoom.y))
	var outside: Array[int] = []
	var outside_large: Array[int] = []
	var inside: Array[int] = []
	var inside_large: Array[int] = []
	var flying: Array[int] = []
	for i in count():
		if _speed[i] >= 0.0 or _found[i] != FOUND_NONE:
			flying.append(i)
		elif screen.has_point(camera * _pos[i]):
			(inside_large if _xp[i] >= POINTER_XP else inside).append(i)
		else:
			(outside_large if _xp[i] >= POINTER_XP else outside).append(i)
	var removed: Array[int] = []
	# Не превращаем самый дальний крупный гем в новую постоянную копилку.
	for group in [outside, outside_large, inside, inside_large, flying]:
		var needed := count() - MERGE_TARGET - removed.size()
		if needed == 0:
			break
		if group.size() < 2:
			continue
		var anchor: int = group[0]
		for i: int in group:
			if target.distance_squared_to(_pos[i]) > target.distance_squared_to(_pos[anchor]):
				anchor = i
		# Собираем соседей дальнего гема, не переносим опыт в пустую точку.
		group.erase(anchor)
		var center := _pos[anchor]
		group.sort_custom(func(a: int, b: int) -> bool:
			return center.distance_squared_to(_pos[a]) < center.distance_squared_to(_pos[b]))
		for n in mini(needed, group.size()):
			var i: int = group[n]
			_xp[anchor] += _xp[i]
			removed.append(i)
		_write_row(anchor)
	# До этого момента индексы всех групп должны оставаться действительными.
	removed.sort()
	for n in range(removed.size() - 1, -1, -1):
		_remove_row(removed[n])


func _physics_process(delta: float) -> void:
	if not is_instance_valid(_player):
		return
	var target := _player.global_position
	_fly(target, delta)
	_find(target)


## Гемы, которые взял магнит, летят к игроку: разгон до предела, как раньше в Gem.
func _fly(target: Vector2, delta: float) -> void:
	var pos := _pos
	var speed := _speed
	var buffer := _buffer
	var moved := false
	for i in pos.size():
		var s: float = speed[i]
		if s < 0.0:
			continue
		s = minf(s + ATTRACT_ACCELERATION * delta, ATTRACT_MAX_SPEED)
		speed[i] = s
		var p: Vector2 = pos[i].move_toward(target, s * delta)
		pos[i] = p
		buffer[i * STRIDE + 3] = p.x
		buffer[i * STRIDE + 7] = p.y
		moved = true
	if moved:
		_queue_upload()


## Касание с кругами игрока по итогу шага: круг подбора и круг магнита плюс радиус гема.
## Срабатывает в начале следующего шага (_apply_found).
func _find(target: Vector2) -> void:
	var camera := get_canvas_transform()
	var screen := get_viewport_rect()
	var best := -1
	var best_distance := INF
	var second := -1
	var second_distance := INF
	var pos := _pos
	var speed := _speed
	var found := _found
	for i in pos.size():
		var d2 := target.distance_squared_to(pos[i])
		var radius := _radius * _buffer[i * STRIDE]
		var pick := _player.pickup_radius + radius
		var pull := _player.magnet_radius + radius
		if d2 < pick * pick:
			found[i] = FOUND_PICKUP
		elif d2 < pull * pull and speed[i] < 0.0:
			found[i] = FOUND_MAGNET
		elif speed[i] < 0.0 and _xp[i] >= POINTER_XP and not screen.has_point(camera * pos[i]):
			if best < 0 or _xp[i] > _xp[best] or (_xp[i] == _xp[best] and d2 < best_distance):
				second = best
				second_distance = best_distance
				best = i
				best_distance = d2
			elif second < 0 or _xp[i] > _xp[second] or (_xp[i] == _xp[second] and d2 < second_distance):
				second = i
				second_distance = d2
	_pointer.visible = best >= 0
	if best >= 0:
		_pointer.point_to(camera * pos[best], _xp[best], COLORS[_tier(_xp[best])])
	# Вторая стрелка только для пары гемов максимального размера.
	_second_pointer.visible = second >= 0 and _xp[second] >= TIERS[-1]
	if _second_pointer.visible:
		_second_pointer.point_to(camera * pos[second], _xp[second], COLORS[-1])
		_second_pointer.avoid_overlap(_pointer.bounds())


## Начало шага: подбор и магнит по тому, что нашёл конец прошлого шага. На паузе шага
## физики не было бы, и находки ждут снятия паузы, как ждала физика.
## Окно уровня ставит паузу посреди цикла, а подбор идёт дальше: сигналы одного шага
## физики тоже приходили все (закон 63).
func _apply_found() -> void:
	if get_tree().paused or not is_instance_valid(_player):
		return
	# С конца: удалённую строку занимает последняя, а она уже пройдена.
	for i in range(_pos.size() - 1, -1, -1):
		var f: int = _found[i]
		if f == FOUND_NONE:
			continue
		_found[i] = FOUND_NONE
		if f == FOUND_MAGNET:
			_speed[i] = 0.0
			continue
		var xp: int = _xp[i]
		_remove_row(i)
		_queue_upload()
		_player.gain_xp(xp)


## Строку i занимает последняя: номера остальных не сдвигаются.
func _remove_row(i: int) -> void:
	var last := _pos.size() - 1
	if i != last:
		_pos[i] = _pos[last]
		_xp[i] = _xp[last]
		_speed[i] = _speed[last]
		_found[i] = _found[last]
		_write_row(i)
	_pos.resize(last)
	_xp.resize(last)
	_speed.resize(last)
	_found.resize(last)
	_queue_upload()


## Буфер уходит в отрисовку в конце кадра, один раз, и на паузе тоже: подобранный
## перед окном уровня гем не висит под окном, как раньше не висел удалённый узел.
func _queue_upload() -> void:
	if not _upload_queued:
		_upload_queued = true
		_upload.call_deferred()


func _upload() -> void:
	_upload_queued = false
	var rid := _multimesh.get_rid()
	RenderingServer.multimesh_set_buffer(rid, _buffer)
	RenderingServer.multimesh_set_visible_instances(rid, _pos.size())


## Вид гема читается из его сцены один раз, при первом выпадении. Все враги роняют
## одну сцену; вторую этот узел не рисует, о ней предупреждение.
func _ensure_look(scene: PackedScene) -> bool:
	if scene == _look:
		return true
	if _look != null:
		if not _other_look_warned:
			_other_look_warned = true
			push_warning("Gems: второй вид гема (%s) не поддержан, рисую как %s." % [scene.resource_path, _look.resource_path])
		return true
	var gem := scene.instantiate() as Gem
	if gem == null:
		push_error("Gems: корень сцены %s — не Gem." % scene.resource_path)
		return false
	_look = scene
	var sprite := gem.get_node("Sprite2D") as Sprite2D
	var size := sprite.texture.get_size() * sprite.scale
	_radius = gem.radius
	_extent = maxf(size.x, size.y) * 0.75
	# Высота квада со знаком минус: QuadMesh в 2D иначе рисует картинку вверх ногами.
	var quad := QuadMesh.new()
	quad.size = Vector2(size.x, -size.y)
	_multimesh = MultiMesh.new()
	_multimesh.transform_format = MultiMesh.TRANSFORM_2D
	_multimesh.use_colors = true
	_multimesh.mesh = quad
	# Своя рамка на весь мир. Рамку MultiMesh для отсечения за экраном Godot берёт один раз
	# и потом не обновляет: без своей гемы пропадали, когда камера уходила от первых гемов.
	# Гемов не больше 300, рисовать их всегда дешевле, чем пересчитывать рамку.
	_multimesh.custom_aabb = AABB(Vector3(-1.0e6, -1.0e6, -1.0), Vector3(2.0e6, 2.0e6, 2.0))
	_multimesh.instance_count = MAX_ON_MAP
	_multimesh.visible_instance_count = 0
	_buffer.resize(MAX_ON_MAP * STRIDE)
	var view := MultiMeshInstance2D.new()
	var gem_material := ShaderMaterial.new()
	gem_material.shader = preload("res://resources/shader/gem.gdshader")
	view.material = gem_material
	view.multimesh = _multimesh
	view.texture = sprite.texture
	add_child(view)
	gem.free()
	return true
