class_name Pickup
extends Area2D

@export var equipment: Equipment

@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	match equipment.type:
		Equipment.Type.COAT: sprite.texture = preload("uid://cxr8oav62ut8k")
		Equipment.Type.SHOE: sprite.texture = preload("uid://b2lywhw20licl")
		Equipment.Type.GLOVE: sprite.texture = preload("uid://dv4lxdmidbua6")
