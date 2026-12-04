extends Node

@export var entity: Node2D


func _physics_process(delta: float) -> void:
	entity.position += Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down") * Stats.speed * delta
