extends CanvasLayer

@onready var hp_bar: TextureProgressBar = $MarginContainer/HBoxContainer/HpBar


func _process(_delta: float) -> void:
	hp_bar.value = Stats.hp
	hp_bar.max_value = Stats.max_hp
