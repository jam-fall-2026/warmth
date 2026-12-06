extends Area2D

@export var entity: Node2D


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"accept"):
		var pickup := get_overlapping_areas().get(0) as Pickup
		if pickup:
			pickup.queue_free()
			
			var equipment := pickup.equipment
			
			if equipment.scene:
				var node = equipment.scene.instantiate()
				node.entity = entity
				if equipment.type == Equipment.Type.COAT:
					node.pad(Stats.coats.size() * 24)
				elif equipment.type == Equipment.Type.SHOE and Stats.boots:
					Stats.unapply(Stats.boots)
					var dropped_pickup := preload("uid://bx67t0qdrebpe").instantiate()
					dropped_pickup.equipment = Stats.boots
					dropped_pickup.position = entity.position
					entity.add_sibling(dropped_pickup)
				elif equipment.type == Equipment.Type.GLOVE and Stats.gloves:
					Stats.unapply(Stats.gloves)
					var dropped_pickup := preload("uid://bx67t0qdrebpe").instantiate()
					dropped_pickup.equipment = Stats.gloves
					dropped_pickup.position = entity.position
					entity.add_sibling(dropped_pickup)
				
				entity.add_child(node)
			
			Stats.apply(equipment)
