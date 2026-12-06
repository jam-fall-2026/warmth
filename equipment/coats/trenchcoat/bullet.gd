extends CharacterBody2D

const LIFETIME: int = 2

@onready var hitbox: Area2D = $Area2D

var trajectory: Vector2
var speed: int
var damage: int = 0


func _ready() -> void:
	await get_tree().create_timer(LIFETIME).timeout
	queue_free()


func _physics_process(_delta: float) -> void:
	for body in hitbox.get_overlapping_bodies():
		body.get_node("HealthComponent").hp -= damage
	
	self.velocity = trajectory * speed
	self.move_and_slide()
