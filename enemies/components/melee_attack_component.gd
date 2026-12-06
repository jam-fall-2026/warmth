extends Node

@export var entity: CharacterBody2D
@export var attack_speed: float = 1
@export var damage: int = 1
@export var knockback: float = 5000
@export var cooldown: float = .5

var is_on_cooldown: bool = true
var disabled: bool = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if disabled:
		return
	var player: Node2D = get_tree().get_first_node_in_group(&"player")
	if not player: return
	var distance: Vector2 = player.global_position - entity.global_position
	if absf(distance.x) < 200 and absf(distance.y) < 200 and !is_on_cooldown:
		player.get_node(^"PlayerComponent").damage(damage)
		is_on_cooldown = true
		$Timer.start(cooldown)

func _on_timer_timeout() -> void:
	is_on_cooldown = false
