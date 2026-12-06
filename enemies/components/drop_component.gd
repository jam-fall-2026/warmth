extends Node

@export var entity: Node2D

@export_range(0, 1) var drop_chance: float = 1
@export_range(0, 2, 0.01, "or_greater") var common_chance: float = 1
@export_range(0, 2, 0.01, "or_greater") var uncommon_chance: float = 0.5
@export_range(0, 2, 0.01, "or_greater") var rare_chance: float = 0.25
@export var drop_pool: Array[Equipment]


func trigger() -> void:
	if not drop_pool.is_empty() and randf() <= drop_chance * 4:
		var equipment: Equipment
		
		if randf() < 0.05:
			equipment = preload("uid://p8s4irsdhjqd")
		else:
			var weights: Array[float]
			
			for drop in drop_pool:
				var weight: float
				match drop.rarity:
					Equipment.Rarity.COMMON: weight = common_chance
					Equipment.Rarity.UNCOMMON: weight = uncommon_chance
					Equipment.Rarity.RARE: weight = rare_chance
				weights.append(weight)
			
			var rng := RandomNumberGenerator.new()
			equipment = drop_pool.get(rng.rand_weighted(weights))
		
		var pickup := preload("uid://bx67t0qdrebpe").instantiate()
		pickup.equipment = equipment
		pickup.position = entity.position
		entity.add_sibling(pickup)
