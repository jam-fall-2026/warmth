extends Node

signal hp_changed(value: int)
signal max_hp_changed(value: int)

const BASE_MAX_HP = 10
const BASE_ACCEL = 22

var hp = BASE_MAX_HP
var max_hp = BASE_MAX_HP
var accel = BASE_ACCEL

var boots: Equipment
var gloves: Equipment
var coats: Array[Equipment]


func apply(equipment: Equipment) -> void:
	max_hp += equipment.hp_bonus
	accel *= equipment.accel_mult
	
	match equipment.type:
		Equipment.Type.SHOE: boots = equipment
		Equipment.Type.GLOVE: gloves = equipment
		Equipment.Type.COAT: coats.append(equipment)
