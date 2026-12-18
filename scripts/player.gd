extends Actor
class_name Player

## Сигнал сообщающий о здоровье игрока
signal health_changed(current: float, maximum: float)
## Прогресс внутри уровня и полная цена перехода на следующий.
signal xp_changed(level: int, progress: int, cost: int)
signal kills_changed(kills: int)
## Раз в секунду обновляем таймер времени жизни
signal survival_time_changed(seconds: float)
##Получен уровень. Передаёт себя: окно выбора нужно, к кому применять апгрейд
signal leveled_up(player: Player)
##Забег окончен. Итоги в аргументах, чтобы экрану не лезть в игрока.
signal run_ended(kills: int, survival_time: float, level: int)

const MIN_FIRE_PERIOD: float = 0.01

@export var speed: float = 200.0
@export var max_health: float = 100
@export var weapons:Array[WeaponData] = []
@export var mass: float = 8.0
@export var body_radius: float = 30.0
## Враг касается игрока и бьёт контактным уроном, когда их центры ближе, чем этот
## радиус плюс радиус тела врага (EnemyData.get_hit_radius). Касания считает Horde.
@export var hurt_radius: float = 45.0
## Тело игрока для снарядов и зон врагов: круг этого радиуса. Раньше — CapsuleShape2D
## радиусом 15 и высотой 30, то есть тот же круг. Попадания считает Horde.
@export var hit_radius: float = 15.0
## Радиус притяжения гемов: магнит берёт гем, когда его центр ближе этого плюс радиус
## гема (Gem.radius). Касание считает Gems, раньше — круг MagnetArea.
@export var magnet_radius: float = 100.0
## Радиус подбора гемов, так же плюс радиус гема. Раньше — круг PickupArea:
## радиус 10 при масштабе 4.
@export var pickup_radius: float = 40.0

@export_group("Прогрессия опыта")
## Цена первой карты. Рядовой гоблин даёт 10 XP.
@export_range(1, 5000, 1, "or_greater") var first_level_xp := 250
## Постоянная прибавка к цене за уровень, определяет поздний темп.
@export_range(1, 500, 1, "or_greater") var xp_per_level := 25
## Дополнительный рост цены по мере уплотнения орды. Ноль — линейная цена.
@export_range(0, 10000, 10, "or_greater") var xp_ramp := 1800
## Через сколько повышений достигается половина дополнительного роста.
@export_range(0.1, 30.0, 0.1, "or_greater") var xp_ramp_half_levels := 3.0

## За весь забег, включая уже потраченный опыт. Используется в статистике.
var current_xp := 0
var level := 1
var _level_start_xp := 0
var xp_to_next_lv: int:
	get:
		return level_cost(level)
var survival_time:float = 0.0
var kills:int = 0
var weapon_timers: Array[Timer] = []
## Ультимейт может взять движение на себя, не останавливая таймеры и оружие.
var movement_locked := false
var invulnerable := false
const Meadow = preload("res://scripts/meadow.gd")
@onready var _meadow: Meadow = get_node_or_null("../../Meadow")

func get_target_group() -> StringName:
	return &"enemies"

func _ready():
	# Начальное состояние объявляется так же, как любое изменение.
	heal_to_full()
	xp_changed.emit(level, current_xp - _level_start_xp, xp_to_next_lv)
	kills_changed.emit(kills)
	survival_time_changed.emit(survival_time)
	_setup_weapons()

func _physics_process(delta):
	if _tint_pending:
		_update_tint(delta)
	if not movement_locked:
		_walk(delta)
	if not is_dead:
		var whole_seconds := int(survival_time)
		survival_time = survival_time + delta
		if int(survival_time) != whole_seconds:
			survival_time_changed.emit(survival_time)

func take_damage(amount: float, source_effect: StatusEffectData = null) -> void:
	if not invulnerable:
		super.take_damage(amount, source_effect)

func _walk(delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up","move_down")
	velocity = direction * speed * status_speed_mult
	var motion: Vector2 = velocity * delta
	if _meadow != null:
		var start := global_position
		global_position = _meadow.move_body(start, motion, body_radius)
		# Командиры прогнозируют движение по фактической скорости героя.
		if global_position != start + motion and delta > 0.0:
			velocity = (global_position - start) / delta
	else:
		global_position += motion
	
func _on_health_changed() -> void:
	health_changed.emit(current_health, max_health)
	
## static: состояния игрока не трогает, поэтому ей пользуется и UI.
static func format_time(seconds_value: float) -> String:
	var total_seconds = int(seconds_value)
	# Целочисленное деление намеренно: нужны полные минуты, остаток берётся ниже через %.
	@warning_ignore("integer_division")
	var minutes = total_seconds / 60
	var seconds = total_seconds % 60
	if total_seconds >= 60:
		return str(minutes) + " мин " + str(seconds) + " сек"
	else:
		return str(seconds) + " сек"

## Цена одного перехода, а не сумма XP с начала забега.
func level_cost(from_level: int) -> int:
	var n := maxi(0, from_level - 1)
	var ramp := maxf(0.0, xp_ramp) * n / (n + maxf(0.1, xp_ramp_half_levels))
	return maxi(1, first_level_xp) + maxi(1, xp_per_level) * n + roundi(ramp)


func gain_xp(amount: int) -> void:
	if amount <= 0:
		return
	current_xp += amount
	var levels_gained := 0
	var cost := xp_to_next_lv
	while current_xp - _level_start_xp >= cost:
		_level_start_xp += cost
		level += 1
		cost = xp_to_next_lv
		levels_gained += 1
	if levels_gained > 0:
		heal_to_full()
		# Сигнал на каждый уровень: окно выбора ставит лишние в очередь.
		for i in levels_gained:
			leveled_up.emit(self)
	xp_changed.emit(level, current_xp - _level_start_xp, cost)

func add_kill():
	kills = kills + 1
	kills_changed.emit(kills)

func _die() -> void:
	print("Game Over")
	set_physics_process(false)
	run_ended.emit(kills, survival_time, level)

## Единственный путь лечения. Присваивает ровно максимум, поэтому верхняя
## граница здоровья держится ПО ПОСТРОЕНИЮ, а не клампом. Появится ЧАСТИЧНОЕ
## лечение — делать его методом с clampf(…, 0.0, max_health) здесь же, поле
## напрямую не увеличивать: бар молча обрежет значение, а лейбл покажет
## "130/100". Для врагов границы нет вовсе — max_health живёт только у игрока;
## понадобится лекарь-враг — виртуальный get_max_health() (у врага → enemy_data.health).
func heal_to_full() -> void:
	current_health = max_health
	_on_health_changed()

## Единственная точка применения апгрейда. Последствия (таймеры, лечение под новым максимум) - 
## - забота игрока, а не окна выбора
func apply_upgrade(upgrade: UpgradeData) -> void:
	upgrade.apply(self)
	refresh_weapon_timers()
	heal_to_full()

func refresh_weapon_timers() -> void:
	for i in weapon_timers.size():
		weapon_timers[i].wait_time = maxf(weapons[i].fire_rate / weapons[i].attack_speed_mult, MIN_FIRE_PERIOD)

func _setup_weapons():
	for i in weapons.size():
		weapons[i] = weapons[i].duplicate()
		# duplicate() не копирует массивы: без этого грант-тег запишется в сам .tres
		# и переживёт рестарт забега (проверено на 4.6).
		weapons[i].tags = weapons[i].tags.duplicate()
		# Свои копии эффектов: апгрейд эффекта не должен попасть в .tres.
		# Типизированный массив собираем циклом: map() вернул бы нетипизированный.
		var effects: Array[StatusEffectData] = []
		for effect in weapons[i].on_hit_effects:
			if effect != null:
				effects.append(effect.duplicate())
		weapons[i].on_hit_effects = effects
		weapons[i].validate_grant_effects()
		var bonuses = weapons[i].get("weapon_bonuses")
		if bonuses != null:
			weapons[i].set("weapon_bonuses", bonuses.duplicate())
		var trajectory = weapons[i].get("base_trajectory")
		if trajectory != null:
			weapons[i].set("base_trajectory", trajectory.duplicate())
	for weapon in weapons:
		var timer = Timer.new()
		timer.wait_time = maxf(weapon.fire_rate / weapon.attack_speed_mult, MIN_FIRE_PERIOD)
		timer.timeout.connect(weapon.fire.bind(self))
		add_child(timer)
		weapon_timers.append(timer)
		timer.start()
