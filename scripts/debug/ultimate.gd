extends Node2D
## Общий слот: только экипированная способность получает шаги физики.
@export_group("Ультимейт")
## От нажатия до следующего применения, без учёта пауз.
@export_range(1, 180, 1, "suffix:с") var cooldown := 45.0
## Дальность отбрасывания выживших. Крупные цели смещаются меньше.
@export_range(0, 400, 5, "suffix:px") var knockback := 185.0

const GOLD := Color("ffcd69")
const JADE := Color("71ffdd")
const PUSH_TIME := 0.2

@onready var player: Player = $"../Scene/Player"
@onready var horde: Horde = $"../Horde"
@onready var meadow := $"../Meadow"
@onready var status: Label = $"../HUD/UltimateStatus"
@onready var feedback := $"../ImpactFeedback"

var title: String
var accent := GOLD
var cooldown_left := 0.0
var _armed := true

class Push:
	var generation: int
	var displacement: Vector2
	var remaining := PUSH_TIME

var _pushes: Dictionary[int, Push] = {}


func _ready() -> void:
	# После обновления препятствий, до атак и снимка координат Horde.
	process_physics_priority = -4
	_status()


func equip(selected: bool) -> void:
	set_physics_process(selected)
	if selected:
		# Пробел, которым подтвердили выбор, не расходует ультимейт.
		_armed = not Input.is_action_pressed("ultimate")
		_status()


func _physics_process(delta: float) -> void:
	if player.is_dead:
		return
	var previous := ceili(cooldown_left)
	cooldown_left = maxf(0.0, cooldown_left - delta)
	var trigger := _armed and cooldown_left <= 0.0 and Input.is_action_just_pressed("ultimate")
	if not Input.is_action_pressed("ultimate"):
		_armed = true
	if trigger:
		cooldown_left = cooldown
	if previous != ceili(cooldown_left):
		_status()
	_step(delta, trigger)
	if not _pushes.is_empty():
		_push_survivors(delta)


func _step(_delta: float, _trigger: bool) -> void:
	pass


func _push(t: int, outward: Vector2) -> void:
	if knockback <= 0.0:
		return
	var push := Push.new()
	push.generation = horde.generation(t)
	push.displacement = outward * knockback * clampf(10.0 / maxf(horde.data_of(t).mass, 1.0), 0.4, 1.0)
	_pushes[t] = push


func _push_survivors(delta: float) -> void:
	for t: int in _pushes.keys():
		var push := _pushes[t]
		if horde.is_same(t, push.generation) and not horde.is_dead(t):
			var old := push.remaining / PUSH_TIME
			push.remaining = maxf(0.0, push.remaining - delta)
			var left := push.remaining / PUSH_TIME
			var motion := push.displacement * (old * old - left * left)
			horde.pos[t] = meadow.move_body(horde.pos[t], motion, horde.data_of(t).body_radius)
			if left > 0.0:
				continue
		_pushes.erase(t)


func _status() -> void:
	status.text = "[Пробел]  %s  •  %s" % [title, "Готов" if cooldown_left <= 0 else "%d с" % ceili(cooldown_left)]
	status.modulate = accent if cooldown_left <= 0 else Color("cccdd4")
