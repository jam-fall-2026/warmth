class_name EquipmentNode
extends Node2D

@export var entity: CharacterBody2D

var entity_sprite: AnimatedSprite2D

@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	entity_sprite = entity.get_node(^"Sprite")
	entity_sprite.frame_changed.connect(_on_entity_frame_changed)
	_on_entity_frame_changed()


func _on_entity_frame_changed() -> void:
	if sprite:
		sprite.frame = entity_sprite.frame


func pad(amount: float) -> void:
	$Left.position.x -= amount
	$Right.position.x += amount


func _process(_delta: float) -> void:
	scale.x = abs(scale.x) * (-1 if entity_sprite.flip_h else 1)
