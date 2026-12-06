extends CanvasLayer

@onready var hp_bar: TextureProgressBar = $MarginContainer/HBoxContainer/HpBar
@onready var score_total: Label = $MarginContainer/Score/Total
@onready var score_total_pos: Vector2 = $MarginContainer/Score/Total.position


func _ready() -> void:
	hp_bar.max_value = Stats.max_hp
	hp_bar.value = Stats.hp
	
	Stats.hp_changed.connect(hp_bar.set_value)
	Stats.max_hp_changed.connect(hp_bar.set_max)
	Stats.score_added.connect(on_score_added)


func on_score_added(amount: int, total: int) -> void:
	score_total.text = str(total)
	
	score_total.position = score_total_pos + Vector2.from_angle(randf_range(0, TAU)) * 64
	create_tween().tween_property(score_total, ^"position", score_total_pos, 0.1)
