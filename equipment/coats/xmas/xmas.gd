extends EquipmentNode


func _on_timer_timeout() -> void:
	Stats.hp = min(Stats.hp + 1, Stats.max_hp)
