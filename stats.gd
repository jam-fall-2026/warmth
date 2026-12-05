extends Node

const BASE_MAX_HP = 1
const BASE_ACCEL = 22

@export var hp = BASE_MAX_HP
@export var max_hp = BASE_MAX_HP
@export var accel = BASE_ACCEL

@export var boots: Equipment
@export var gloves: Equipment
@export var coats: Array[Equipment]


func apply(equipment: Equipment) -> void:
	max_hp += equipment.hp_bonus
	accel *= equipment.accel_bonus
