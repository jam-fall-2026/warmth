extends Node

@export var entity: Node2D

@export_range(0, 1) var drop_chance: float
@export var drop_pool: Dictionary[Equipment, float]


func trigger() -> void:
	if randf() <= drop_chance:
		var rng := RandomNumberGenerator.new()
		rng.rand_weighted(drop_pool.values())
		var pickup := preload("uid://bx67t0qdrebpe").instantiate()
		pickup.equipment = drop_pool.keys().get(0)
		pickup.position = entity.position
		entity.add_sibling(pickup)
