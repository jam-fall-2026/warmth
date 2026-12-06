extends EquipmentNode

@onready var area_2d: Area2D = $Area2D

var is_on_cooldown: bool = false

func _physics_process(_delta: float) -> void:
	if !is_on_cooldown:
		for body in area_2d.get_overlapping_bodies():
			if !body.is_in_group("player"):
				body.get_node("HealthComponent").hp -= Stats.power
			is_on_cooldown = true
		if is_on_cooldown:
			$Timer.start()

func _on_timer_timeout() -> void:
	is_on_cooldown = false
