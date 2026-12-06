extends CanvasLayer

@onready var hp_bar: TextureProgressBar = $MarginContainer/HBoxContainer/HpBar
@onready var score_total: Label = $MarginContainer/Score/Total


func _ready() -> void:
	hp_bar.max_value = Stats.max_hp
	hp_bar.value = Stats.hp
	
	Stats.hp_changed.connect(hp_bar.set_value)
	Stats.max_hp_changed.connect(hp_bar.set_max)
	Stats.score_added.connect(on_score_added)


func on_score_added(amount: int, total: int) -> void:
	score_total.text = str(total)
