extends Node

@export var entity: CharacterBody2D
@export var projectile: PackedScene
@export var projectile_speed: float = 250
@export var cooldown: float = 1
@export var damage: int = 1

var is_on_cooldown: bool = true
var disabled: bool = false

# Shoots if within the range of the player and not on cooldown
func _physics_process(_delta: float) -> void:
	if disabled:
		return
	var player: Node2D = get_tree().get_first_node_in_group(&"player")
	if not player: return
	var distance: Vector2 = player.global_position - entity.global_position
	if absf(distance.x) < 1000 and absf(distance.y) < 800 and !is_on_cooldown:
		var snowball: CharacterBody2D = projectile.instantiate()
		snowball.position = entity.position
		snowball.trajectory = distance.normalized()
		snowball.speed = projectile_speed
		snowball.damage = damage
		entity.add_sibling(snowball)
		
		is_on_cooldown = true
		$Timer.start(cooldown)


func _on_timer_timeout() -> void:
	is_on_cooldown = false
