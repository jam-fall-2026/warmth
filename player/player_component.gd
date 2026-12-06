extends Node

signal direction_changed(is_left: bool)

@export var entity: CharacterBody2D
@export var sprite: AnimatedSprite2D
@export var hitbox: Area2D
@export var ice_sprite: Node2D

const DASH_ACCEL: float = 1000
const TOP_SPEED: float = 3000

var accel: Vector2 = Vector2(0., 0.)
var vel: Vector2 = Vector2(0., 0.)
var decel: Vector2 = Vector2(0., 0.)

var is_dash_mode: bool = false
var is_dash_on_cooldown: bool = false
var is_facing_left: bool = true : set = _set_is_facing_left

func _physics_process(_delta: float) -> void:
	var movement_input: Vector2 = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	
	if is_dash_mode:
		if movement_input == Vector2(0., 0.):
			if is_facing_left:
				accel = Vector2(-1, 0) * DASH_ACCEL
			else:
				accel = Vector2(1, 0) * DASH_ACCEL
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
	if entity.velocity == Vector2(0., 0.):
		entity.velocity.is_zero_approx()
	
	if entity.velocity.x > 5:
		is_facing_left = false
	elif entity.velocity.x < -5:
		is_facing_left = true
	else:
		pass
	
	if is_facing_left:
		sprite.flip_h = false
	else:
		sprite.flip_h = true
	
	var speed: float = sqrt(entity.velocity.x ** 2 + entity.velocity.y ** 2)
	sprite.speed_scale = speed / 1000
	
	entity.move_and_slide()

func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("projectile"):
		body.queue_free()
	damage(body.damage)


func damage(amount: int) -> void:
	Stats.hp -= amount
	if Stats.hp <= 0:
		ice_sprite.visible = true
		get_tree().paused = true

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		match event.keycode:
			KEY_SPACE:
				if !is_dash_on_cooldown:
					is_dash_mode = true
					is_dash_on_cooldown = true
					await get_tree().create_timer(1).timeout
					is_dash_on_cooldown = false

func _set_is_facing_left(value: bool) -> void:
	if is_facing_left != value:
		direction_changed.emit(value)
	is_facing_left = value


func _on_timeout() -> void:
	pass # Replace with function body.
