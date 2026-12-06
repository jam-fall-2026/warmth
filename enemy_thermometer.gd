extends Node2D

const HP_WIDTH = 1
const GRADIENT = preload("uid://bhj10qe37inal")

@onready var bar: TextureProgressBar = $Bar


func set_value(value: float) -> void:
	bar.value = value
	update_tint()


func set_max_value(value: float) -> void:
	bar.max_value = value
	bar.size.x = bar.custom_minimum_size.x + value * HP_WIDTH
	bar.position.x = bar.size.x * -0.5
	update_tint()


func update_tint() -> void:
	bar.tint_progress = GRADIENT.sample(bar.value / bar.max_value)
