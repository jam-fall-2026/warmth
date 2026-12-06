class_name Pickup
extends Area2D

const BRIGHT_RARITY_COLORS: Array[Color] = [Color.GRAY, Color.GRAY, Color.SKY_BLUE, Color.GOLD]
const DARK_RARITY_COLORS: Array[Color] = [Color.DIM_GRAY, Color.DIM_GRAY, Color.CADET_BLUE, Color.GOLDENROD]

@export var equipment: Equipment

@onready var sprite: Sprite2D = $Sprite2D
@onready var popup: Node2D = $Popup

func _ready() -> void:
	match equipment.type:
		Equipment.Type.COAT: sprite.texture = preload("uid://cxr8oav62ut8k")
		Equipment.Type.SHOE: sprite.texture = preload("uid://b2lywhw20licl")
		Equipment.Type.GLOVE: sprite.texture = preload("uid://dv4lxdmidbua6")
		Equipment.Type.COCOA: sprite.texture = preload("uid://co1wi0yfrrkyy")
	popup.get_node("ItemDescriptionText").text = equipment.description
	popup.get_node("ItemDescriptionBackground").modulate = BRIGHT_RARITY_COLORS[equipment.rarity]
	popup.get_node("RarityText").text = Equipment.Rarity.keys()[equipment.rarity]
	popup.get_node("RarityBackground").modulate = DARK_RARITY_COLORS[equipment.rarity]
	popup.get_node("EBackground").modulate = DARK_RARITY_COLORS[equipment.rarity]

func show_popup():
	var tween: Tween = get_tree().create_tween().set_parallel()
	tween.tween_property(popup, "scale", Vector2(1, 1), .75).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(popup, "position:y", -500, .75).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

func hide_popup():
	var tween: Tween = get_tree().create_tween().set_parallel()
	tween.tween_property(popup, "scale", Vector2(0, 0), .75).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	tween.tween_property(popup, "position:y", 0, .75).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)


func _on_area_entered(_area: Area2D) -> void:
	show_popup()

func _on_area_exited(_area: Area2D) -> void:
	hide_popup()
