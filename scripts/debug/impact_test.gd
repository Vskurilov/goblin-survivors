extends Node2D
## H — включить/выключить отклик в текущем бою. Все эффекты только визуальные и звуковые.

@export_group("Отклик попаданий")
## Стартовое состояние. Во время игры переключается клавишей H.
@export var enabled := true
## Длительность коротких искр при попадании.
@export_range(0.04, 0.3, 0.01, "suffix:с") var spark_time := 0.11
## Дальность разлёта искр в мире.
@export_range(0, 100, 1, "suffix:px") var spark_radius := 42.0
## Как долго виден поверженный враг. Ноль отключает разлёт.
@export_range(0, 0.6, 0.01, "suffix:с") var fall_time := 0.24
## Сдвиг изображения после смерти. Позиция гема и столкновения от него не зависят.
@export_range(0, 180, 1, "suffix:px") var throw_distance := 67.0
## Амплитуда камеры при гибели лидера или нескольких врагов сразу. Ноль отключает тряску.
@export_range(0, 6, 0.1, "suffix:px") var shake_pixels := 1.4

@export_group("Звук")
## Звуки попаданий, гибели врагов и заклинания шамана.
@export var sound_enabled := true
## Громкость удара. У нескольких одновременных попаданий общий звук.
@export_range(-50, 0, 1, "suffix:dB") var volume_db := -13.0
## Максимум звуков попаданий и убийств в секунду. Взрыв шамана звучит отдельно.
@export_range(1, 15) var hits_per_second := 4
## Громкость взрыва шамана.
@export_range(-50, 0, 1, "suffix:dB") var explosion_volume_db := -8.0

const CAPACITY := 48
const PER_FRAME := 10
const SHAKE_TIME := 0.13

class Impact:
	var at: Vector2
	var direction: Vector2
	var spin: float
	var elapsed := 0.0
	var body: Texture2D
	var size: Vector2

@onready var horde: Horde = $"../Horde"
@onready var player: Player = $"../Scene/Player"
@onready var camera: Camera2D = $"../Scene/Player/Camera2D"
var _pool: Array[Impact] = []
var _voices: Array[AudioStreamPlayer] = []
var _sounds: Array[AudioStreamWAV] = []
var _explosion: AudioStreamPlayer
var _rng := RandomNumberGenerator.new()
var _active := 0
var _added := 0
var _kills := 0
var _leader_down := false
var _voice := 0
var _sound_wait := 0.0
var _shake_left := 0.0
var _base_offset: Vector2
var _chains: Array[PackedVector2Array] = []
var _chain_age: Array[float] = []
var _chain_color: Color


func _ready() -> void:
	_base_offset = camera.offset
	for i in CAPACITY:
		_pool.append(Impact.new())
	if DisplayServer.get_name() != "headless":
		for i in 3:
			var voice := AudioStreamPlayer.new()
			add_child(voice)
			_voices.append(voice)
			_sounds.append(_make_hit(i))
		_explosion = AudioStreamPlayer.new()
		_explosion.stream = _make_explosion()
		add_child(_explosion)
		$"../Shaman".exploded.connect(_on_explosion)
	horde.struck.connect(_impact.bind(false))
	horde.died.connect(_impact.bind(true))
	$"../EffectTable".ignited.connect(_on_ignition)


func _on_ignition(path: PackedVector2Array, color: Color) -> void:
	if enabled and _chains.size() < 12:
		_chains.append(path)
		_chain_age.append(0.0)
		_chain_color = color


func _impact(t: int, killed: bool) -> void:
	if not enabled:
		return
	var at := horde.pos[t]
	if not get_viewport_rect().has_point(get_canvas_transform() * at):
		return
	var data := horde.data_of(t)
	var leader := killed and data.draw_order >= 10
	if killed:
		_kills += 1
		_leader_down = _leader_down or leader
	if not leader and (_added >= PER_FRAME or _active >= CAPACITY):
		return
	# Снимок до освобождения строки Horde. Хранить номер врага до конца анимации нельзя.
	var fx := _pool[mini(_active, CAPACITY - 1)]
	_active = mini(_active + 1, CAPACITY)
	_added += 1
	fx.at = at
	fx.elapsed = 0.0
	fx.direction = Vector2.from_angle((at - player.global_position).angle() + _rng.randf_range(-0.45, 0.45))
	fx.spin = _rng.randf_range(0.8, 1.6) * (-1 if fx.direction.x < 0 else 1)
	fx.body = data.texture if killed and fall_time > 0.0 else null
	if fx.body:
		fx.size = fx.body.get_size() * data.visual_scale
		if at.x > player.global_position.x:
			fx.size.x *= -1.0
	queue_redraw()


func ram_sound(finish: bool) -> void:
	if not enabled or not sound_enabled or _voices.is_empty():
		return
	var voice := _voices[_voice]
	_voice = (_voice + 1) % _voices.size()
	voice.stream = _explosion.stream if finish else _sounds[2]
	voice.pitch_scale = 0.78 if finish else 0.62
	voice.volume_db = explosion_volume_db
	voice.play()
	_sound_wait = 0.38


func thunder() -> void:
	if not enabled:
		return
	_shake_left = SHAKE_TIME
	if not sound_enabled or _voices.is_empty():
		return
	# Глубокий раскат с коротким высоким треском поверх.
	ram_sound(true)
	var crack := _voices[_voice]
	_voice = (_voice + 1) % _voices.size()
	crack.stream = _explosion.stream
	crack.pitch_scale = 2.3
	crack.volume_db = explosion_volume_db - 3.0
	crack.play()


func _on_explosion() -> void:
	if not enabled or not sound_enabled:
		return
	_explosion.volume_db = explosion_volume_db
	_explosion.play()
	# Не дублируем взрыв щелчками от всех задетых гоблинов.
	_sound_wait = maxf(_sound_wait, 0.35)


func _process(delta: float) -> void:
	if not _chains.is_empty():
		for i in range(_chains.size() - 1, -1, -1):
			_chain_age[i] += delta
			if _chain_age[i] >= 0.16 + 0.045 * (_chains[i].size() - 2):
				_chains.remove_at(i)
				_chain_age.remove_at(i)
		queue_redraw()
	_sound_wait = maxf(0.0, _sound_wait - delta)
	if _leader_down or _kills >= 3:
		_shake_left = SHAKE_TIME
	if _shake_left > 0.0:
		_shake_left = maxf(0.0, _shake_left - delta)
		var weight := _shake_left / SHAKE_TIME
		camera.offset = _base_offset + Vector2.from_angle(weight * TAU * 2.5) * weight * shake_pixels / camera.zoom
	if sound_enabled and not _voices.is_empty() and _added > 0 and _sound_wait <= 0.0:
		var voice := _voices[_voice]
		_voice = (_voice + 1) % _voices.size()
		voice.stream = _sounds[2 if _leader_down or _kills >= 3 else int(_kills > 0)]
		voice.volume_db = volume_db - (5.0 if _kills == 0 else 0.0)
		voice.pitch_scale = _rng.randf_range(0.90, 1.1)
		voice.play()
		# Небольшой разброс пауз убирает ровный ритм непрерывного огня.
		_sound_wait = (1.0 + _rng.randf_range(0.0, 0.32)) / hits_per_second
	_added = 0
	_kills = 0
	_leader_down = false
	if _active == 0:
		return
	for i in range(_active - 1, -1, -1):
		var fx := _pool[i]
		fx.elapsed += delta
		if fx.elapsed >= spark_time and (not fx.body or fx.elapsed >= fall_time):
			_active -= 1
			_pool[i] = _pool[_active]
			_pool[_active] = fx
	queue_redraw()


func _draw() -> void:
	for i in _chains.size():
		var path := _chains[i]
		for j in path.size() - 1:
			var age := _chain_age[i] - j * 0.045
			if age < 0 or age >= 0.16:
				continue
			var fade := 1.0 - age / 0.16
			var mid := path[j].lerp(path[j + 1], 0.5) + Vector2(6, -12)
			var arc := PackedVector2Array([path[j], mid, path[j + 1]])
			draw_polyline(arc, Color(_chain_color, fade), 9, true)
			draw_polyline(arc, Color("fff3b2", fade), 3, true)
	for i in _active:
		var fx := _pool[i]
		if fx.body and fx.elapsed < fall_time:
			var p := fx.elapsed / fall_time
			var at := fx.at + fx.direction * throw_distance * (2.0 - p) * p
			at.y -= 24 * sin(PI * p)
			draw_set_transform(at, fx.spin * p, Vector2(signf(fx.size.x), 1.0))
			draw_texture_rect(fx.body, Rect2(-fx.size.abs() * 0.5, fx.size.abs()), false, Color(1, 0.8, 0.72, 1.0 - p * p))
			draw_set_transform(Vector2.ZERO)
		if fx.elapsed < spark_time and spark_radius > 0:
			var p := fx.elapsed / spark_time
			var tint := Color("ffcb58") if fx.body else Color("fffad4")
			tint.a = 1.0 - p * p
			for j in 5:
				var ray := fx.direction.rotated(TAU * j / 5 + fx.spin) * spark_radius
				draw_line(fx.at + ray * p, fx.at + ray * (0.65 + p * 0.55), tint, 6.0 - 4.0 * p)


func _unhandled_key_input(event: InputEvent) -> void:
	if event.echo or not event.pressed or event.keycode != KEY_H:
		return
	enabled = not enabled
	if not enabled:
		_chains.clear()
		_chain_age.clear()
		_active = 0
		_added = 0
		_kills = 0
		_leader_down = false
		_shake_left = 0.0
		camera.offset = _base_offset
		for voice in _voices:
			voice.stop()
		if _explosion:
			_explosion.stop()
		queue_redraw()
	print("[бой] Отклик: ", "вкл" if enabled else "выкл")
	get_viewport().set_input_as_handled()


# Три коротких синтезированных удара: атака шумом и затухающий низкий тон.
# Локальный генератор не расходует случайные числа спавнера и оружия.
func _make_hit(strength: int) -> AudioStreamWAV:
	var sound := AudioStreamWAV.new()
	sound.mix_rate = 22050
	sound.format = AudioStreamWAV.FORMAT_16_BITS
	var duration := 0.07 + 0.045 * strength
	var samples := int(duration * sound.mix_rate)
	var bytes := PackedByteArray()
	bytes.resize(samples * 2)
	var phase := 0.0
	for i in samples:
		var p := float(i) / samples
		phase += TAU * (155 - 38 * strength + 165 * exp(-16 * p)) / sound.mix_rate
		var click := _rng.randf_range(-0.42, 0.42) * exp(-13 * p)
		var tone := sin(phase) * (0.32 + strength * 0.1) * exp(-5 * p)
		bytes.encode_s16(i * 2, int((click + tone) * 32767))
	sound.data = bytes
	return sound


# Резкий треск, падающий бас и затухающий низкочастотный гул.
func _make_explosion() -> AudioStreamWAV:
	var sound := AudioStreamWAV.new()
	sound.mix_rate = 22050
	sound.format = AudioStreamWAV.FORMAT_16_BITS
	var samples := int(0.85 * sound.mix_rate)
	var bytes := PackedByteArray()
	bytes.resize(samples * 2)
	var phase := 0.0
	var rumble := 0.0
	for i in samples:
		var t := float(i) / sound.mix_rate
		var noise := _rng.randf_range(-1.0, 1.0)
		rumble = lerpf(rumble, noise, 0.09)
		phase += TAU * (46.0 + 135.0 * exp(-24.0 * t)) / sound.mix_rate
		var crack := noise * 0.46 * exp(-32.0 * t)
		var bass := (sin(phase) + 0.32 * sin(phase * 2.03)) * 0.55 * exp(-8.0 * t)
		var tail := rumble * 1.55 * exp(-5.4 * t)
		var fade := minf(1.0, (0.85 - t) * 20.0)
		bytes.encode_s16(i * 2, int(tanh(crack + bass + tail) * fade * 32767))
	sound.data = bytes
	return sound
