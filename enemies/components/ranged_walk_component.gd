extends Node

# Similar to walk_component but tries to keep a distance from the player

@export var entity: CharacterBody2D
@export var speed: float
@export var hp: int

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	var player: Node2D = get_tree().get_first_node_in_group(&"player")
	if not player: return
	var distance: Vector2 = player.global_position - entity.global_position
	if distance.x > 0:
		distance.x -= 500
	else:
		distance.x += 500
	if distance.y > 0:
		distance.y -= 500
	else:
		distance.y += 500
	entity.velocity = (distance).limit_length() * speed
	entity.move_and_slide()
