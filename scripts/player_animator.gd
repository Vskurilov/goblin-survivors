class_name PlayerAnimator
extends AnimationPlayer

## Выбирает анимацию дворфа по движению и событиям игрока.
## Узел — дочерний у Player, рядом с Sprite2D; кадры двигает библиотека dwarf_animations.

## Доля скорости игрока, выше которой ходьба сменяется бегом (стик геймпада даёт неполную скорость).
@export var run_threshold: float = 0.6
## Ниже этой скорости (px/с) стоим.
@export var idle_speed: float = 5.0
## Анимация удара не перезапускается чаще: контактный урон идёт каждый шаг физики.
@export var hit_cooldown: float = 0.5

@onready var _player: Player = get_parent()
@onready var _sprite: Sprite2D = get_parent().get_node("Sprite2D")

var _last_health: float = 0.0
var _hit_cooldown_left: float = 0.0
var _dead: bool = false
var _interrupted: StringName
var _step_time := 0.0

func _ready() -> void:
	_last_health = _player.current_health
	_player.health_changed.connect(_on_health_changed)
	_player.run_ended.connect(_on_run_ended)
	play(&"idle")

func _process(delta: float) -> void:
	if _dead:
		return
	_hit_cooldown_left = maxf(_hit_cooldown_left - delta, 0.0)
	var velocity: Vector2 = _player.velocity
	# Смотрит туда, куда идёт; стоя — туда, куда шёл.
	if absf(velocity.x) > idle_speed:
		var flip: bool = velocity.x < 0.0
		if _sprite.flip_h != flip:
			_sprite.flip_h = flip
	var moving_speed: float = velocity.length()
	if is_playing() and current_animation in [&"attack", &"hit"]:
		return
	var next: StringName = &"idle"
	if moving_speed > _player.speed * run_threshold:
		next = &"run"
	elif moving_speed > idle_speed:
		next = &"walk"
	var pace := moving_speed / maxf(_player.speed, 1.0)
	if next == &"walk":
		pace *= 2.0
	speed_scale = 1.0 if next == &"idle" else clampf(pace, 0.55, 1.6)
	if current_animation != next:
		play(next)
		if next == _interrupted:
			seek(_step_time, true)
		_interrupted = &""

## Для тяжёлого удара кнопкой (гибридный бой): позвать в момент удара.
func play_attack() -> void:
	if not _dead:
		_interrupted = &""
		speed_scale = 1.0
		play(&"attack")

func _on_health_changed(current: float, _maximum: float) -> void:
	var lost: bool = current < _last_health
	_last_health = current
	if lost and current > 0.0 and not _dead and _hit_cooldown_left <= 0.0 and current_animation != "attack":
		# После отдачи продолжаем прерванный шаг, даже если толпа бьёт непрерывно.
		_interrupted = current_animation
		_step_time = current_animation_position
		_hit_cooldown_left = hit_cooldown
		speed_scale = 1.0
		play(&"hit")

func _on_run_ended(_kills: int, _survival_time: float, _level: int) -> void:
	_dead = true
	# Экран конца забега ставит дерево на паузу: смерть должна доиграть под ним.
	process_mode = Node.PROCESS_MODE_ALWAYS
	speed_scale = 1.0
	play(&"death")
