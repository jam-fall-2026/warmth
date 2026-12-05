extends Area2D

@export var entity: Node2D


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"accept"):
		var pickup := get_overlapping_areas().get(0) as Pickup
		if pickup:
			pickup.queue_free()
			
			var equipment := pickup.equipment
			Stats.apply(equipment)
			
			var node = equipment.scene.instantiate()
			node.entity = entity
			if equipment.type == Equipment.Type.COAT:
				node.scale.x = 1 + (Stats.coats.size() - 1) * 0.125
			entity.add_child(node)
