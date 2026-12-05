extends Node

@export var entity: Node2D

var accel: Vector2 = Vector2(0., 0.)
var vel: Vector2 = Vector2(0., 0.)
var decel: Vector2 = Vector2(0., 0.)

func _physics_process(delta: float) -> void:
	var input: Vector2 = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	accel = input * Stats.accel
	decel.x = absf(vel.x) ** .4
	decel.y = absf(vel.y) ** .4
	if vel.x < 0:
		decel.x *= -1
	if vel.y < 0:
		decel.y *= -1
	vel += accel - decel
	#vel.clamp(Vector2(-Stats.max_speed, -Stats.max_speed), Vector2(Stats.max_speed, Stats.max_speed))
	entity.position += vel * delta
