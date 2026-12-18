extends ReactionData
## Молния + огонь. Обе стихии остаются на цели; копии не запускают новые цепи.

## Сколько новых целей может поджечь одна реакция. Ноль отключает распространение.
@export_range(0, 12, 1) var jumps := 3
## Максимальное расстояние между центрами соседних целей на каждом шаге.
@export_range(20, 600, 5, "suffix:px") var jump_radius := 180.0


func spreads_on_hit() -> bool:
	return true


func react(table: EffectTable, target: int, incoming_row: int) -> void:
	if target < 0 or jumps <= 0:
		return
	var source := incoming_row
	if not table.is_burn(source):
		# При ударе молнией переносим один свежий стак, не сумму всего огнемёта.
		var rows := table.rows_of(target)
		for i in range(rows.size() - 1, -1, -1):
			if table.is_burn(rows[i]):
				source = rows[i]
				break
	if table.is_burn(source):
		table.queue_ignition(target, source, jumps, jump_radius, flash_color)
