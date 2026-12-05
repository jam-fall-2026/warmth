extends CharacterBody2D

const LIFETIME: int = 2

var trajectory: Vector2
var speed: int
var damage: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(LIFETIME).timeout
	queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	self.velocity = trajectory * speed
	self.move_and_slide()
