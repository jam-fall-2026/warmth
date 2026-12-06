extends Node

@export var entity: Node2D

@export_range(0, 1) var drop_chance: float = 1
@export_range(0, 2, 0.01, "or_greater") var common_chance: float = 1
@export_range(0, 2, 0.01, "or_greater") var uncommon_chance: float = 1
@export_range(0, 2, 0.01, "or_greater") var rare_chance: float = 1
@export var drop_pool: Array[Equipment]


func trigger() -> void:
	if not drop_pool.is_empty() and randf() <= drop_chance:
		var weights: Array[float]
		
		for equipment in drop_pool:
			var weight: float
			match equipment.rarity:
				Equipment.Rarity.COMMON: weight = 1 * common_chance
				Equipment.Rarity.UNCOMMON: weight = 0.5 * uncommon_chance
				Equipment.Rarity.RARE: weight = 0.25 * rare_chance
			weights.append(weight)
		
		var rng := RandomNumberGenerator.new()
		rng.rand_weighted(weights)
		var pickup := preload("uid://bx67t0qdrebpe").instantiate()
		pickup.equipment = drop_pool.get(0)
		pickup.position = entity.position
		entity.add_sibling(pickup)
