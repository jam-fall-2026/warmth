extends Node

@export var entity: CharacterBody2D

const DASH_ACCEL: float = 1000
const TOP_SPEED: float = 3000

var accel: Vector2 = Vector2(0., 0.)
var vel: Vector2 = Vector2(0., 0.)
var decel: Vector2 = Vector2(0., 0.)

var is_dash_mode: bool = false
var is_dash_on_cooldown: bool = false

func _physics_process(_delta: float) -> void:
	var movement_input: Vector2 = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	if is_dash_mode:
		if movement_input == Vector2(0., 0.):
			print("Still dash to be implemented")
		else:
			accel = movement_input * DASH_ACCEL
		is_dash_mode = false
	else:
		accel = movement_input * Stats.accel
	decel.x = absf(entity.velocity.x) ** .4
	decel.y = absf(entity.velocity.y) ** .4
	if entity.velocity.x < 0:
		decel.x *= -1
	if entity.velocity.y < 0:
		decel.y *= -1
	entity.velocity += accel - decel
	entity.velocity = entity.velocity.clamp(Vector2(-TOP_SPEED, -TOP_SPEED), Vector2(TOP_SPEED, TOP_SPEED))
	entity.move_and_slide()

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		match event.keycode:
			KEY_SPACE:
				if !is_dash_on_cooldown:
					is_dash_mode = true
					is_dash_on_cooldown = true
					await get_tree().create_timer(1).timeout
					is_dash_on_cooldown = false
