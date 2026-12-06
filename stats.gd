extends Node

signal hp_changed(value: int)
signal max_hp_changed(value: int)
signal score_added(add: int, total: int)

const BASE_MAX_HP = 10
const BASE_ACCEL = 22

var hp = BASE_MAX_HP : set = _set_hp
var max_hp = BASE_MAX_HP : set = _set_max_hp
var accel = BASE_ACCEL
var power: float = 1

var boots: Equipment
var gloves: Equipment
var coats: Array[Equipment]

var _score: int

func apply(equipment: Equipment) -> void:
	max_hp += equipment.hp_bonus
	hp += equipment.hp_bonus + equipment.heal
	accel *= equipment.accel_mult
	power *= equipment.power_mult
	
	match equipment.type:
		Equipment.Type.SHOE: boots = equipment
		Equipment.Type.GLOVE: gloves = equipment
		Equipment.Type.COAT: coats.append(equipment)

func unapply(equipment: Equipment) -> void:
	if !equipment:
		return
	max_hp -= equipment.hp_bonus
	accel /= equipment.accel_mult

func _set_hp(hp_value : int) -> void:
	hp = hp_value
	hp_changed.emit(hp_value)

func _set_max_hp(max_hp_value : int) -> void:
	max_hp = max_hp_value
	max_hp_changed.emit(max_hp_value)

func add_score(amount: int) -> void:
	_score += amount
	score_added.emit(amount, _score)
