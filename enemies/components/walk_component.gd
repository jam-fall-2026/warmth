extends Node

@export var entity: CharacterBody2D
@export var speed: float
@export var hp: int

@export var sprite: Sprite2D

func _physics_process(_delta: float) -> void:
	var player: Node2D = get_tree().get_first_node_in_group(&"player")
	if not player: return
	entity.velocity = (player.global_position - entity.global_position).limit_length() * speed
	if sprite: sprite.flip_h = entity.velocity.x > 0
	entity.move_and_slide()
