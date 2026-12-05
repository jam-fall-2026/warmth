extends Node

@export var entity: CharacterBody2D
@export var speed: float
@export var hp: int

func _physics_process(_delta: float) -> void:
	var player: Node2D = get_tree().get_first_node_in_group(&"player")
	if not player: return
	entity.velocity = (player.global_position - entity.global_position).limit_length() * speed
	entity.move_and_slide()
