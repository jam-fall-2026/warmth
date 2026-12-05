extends EquipmentNode

@onready var area_2d: Area2D = $Area2D


func _physics_process(_delta: float) -> void:
	for body in area_2d.get_overlapping_bodies():
		body.hp -= 1
