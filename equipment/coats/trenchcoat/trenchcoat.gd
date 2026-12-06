extends EquipmentNode

@export var projectile: PackedScene
@export var projectile_speed: float = 250
@export var cooldown: float = 5

@onready var area_2d: Area2D = $Area2D
@onready var timer: Timer = $Timer

var is_on_cooldown: bool = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if !is_on_cooldown:
		var target = area_2d.get_overlapping_bodies().pick_random()
		if !target:
			return
		var distance: Vector2 = target.global_position - entity.global_position
		var bullet: CharacterBody2D = projectile.instantiate()
		bullet.position = entity.position
		bullet.trajectory = distance.normalized()
		bullet.speed = projectile_speed
		bullet.damage = Stats.power
		bullet.look_at(target.global_position - bullet.global_position)
		entity.add_sibling(bullet)
		
		is_on_cooldown = true
		$Timer.start(cooldown)


func _on_timer_timeout() -> void:
	is_on_cooldown = false
