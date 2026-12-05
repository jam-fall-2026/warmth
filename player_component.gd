extends Node

@export var entity: CharacterBody2D

var accel: Vector2 = Vector2(0., 0.)
var vel: Vector2 = Vector2(0., 0.)
var decel: Vector2 = Vector2(0., 0.)

func _physics_process(_delta: float) -> void:
	var input: Vector2 = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	accel = input * Stats.accel
	decel.x = absf(entity.velocity.x) ** .4
	decel.y = absf(entity.velocity.y) ** .4
	if entity.velocity.x < 0:
		decel.x *= -1
	if entity.velocity.y < 0:
		decel.y *= -1
	#vel.clamp(Vector2(-Stats.max_speed, -Stats.max_speed), Vector2(Stats.max_speed, Stats.max_speed))
	entity.velocity += accel - decel
	entity.move_and_slide()
