extends CanvasLayer

@onready var hp_bar: TextureProgressBar = $MarginContainer/HBoxContainer/HpBar


func _ready() -> void:
	hp_bar.max_value = Stats.max_hp
	hp_bar.value = Stats.hp
	
	Stats.hp_changed.connect(hp_bar.set_value)
	Stats.max_hp_changed.connect(hp_bar.set_max)
