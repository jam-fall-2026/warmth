class_name Equipment
extends Resource

enum Type {
	NONE,
	COAT,
	SHOE,
	GLOVE,
	COCOA,
}

enum Rarity {
	NONE,
	COMMON,
	UNCOMMON,
	RARE
}

@export var name: String
@export var type: Type
@export var rarity: Rarity
@export_multiline var description: String = "[ITEM DESCRIPTION]"
@export var scene: PackedScene

@export_range(0, 100, 1, "or_greater", "suffix:hp") var heal: int = 0
@export_range(0, 100, 1, "or_greater", "suffix:hp") var hp_bonus: int = 1
@export_range(0, 2, 0.01, "or_greater", "suffix:×") var accel_mult: float = 1
@export_range(0, 2, 0.01, "or_greater", "suffix:×") var power_mult: float = 1
