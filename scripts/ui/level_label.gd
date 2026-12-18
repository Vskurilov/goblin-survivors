extends Label

## Уровень и опыт игрока. Слушает Player.xp_changed.
func _on_player_xp_changed(level: int, progress: int, cost: int) -> void:
	text = "Уровень: %d | XP: %d / %d" % [level, progress, cost]
