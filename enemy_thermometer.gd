extends Node2D

const HP_WIDTH = 1
const GRADIENT = preload("uid://bhj10qe37inal")

@export var health_component: Node

var hp: int

@onready var bar: TextureProgressBar = $Bar


func _ready() -> void:
	set_max_value(health_component.max_hp)
	set_value(health_component.hp)
	health_component.hp_changed.connect(set_value)


func set_value(value: int) -> void:
	hp = value
	bar.value = bar.max_value - hp
	update_tint()


func set_max_value(value: int) -> void:
	bar.max_value = value
	bar.value = bar.max_value - hp
	bar.size.x = bar.custom_minimum_size.x + value * HP_WIDTH
	bar.position.x = bar.size.x * -0.5
	update_tint()


func update_tint() -> void:
	bar.tint_progress = GRADIENT.sample(1 - bar.value / bar.max_value)
