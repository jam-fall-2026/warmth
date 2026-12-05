extends Node

@export var entity: CharacterBody2D
@export var max_hp: int

@onready var hp: int = max_hp : set = _set_hp

var is_dead: bool = false

func _set_hp(hp_value : int) -> void:
	hp = hp_value
	if hp <= 0 and !is_dead:
		die()

func die() -> void:
	is_dead = true
	$"../DropComponent".trigger()
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(entity, "modulate:a", 0, 1)
	await tween.finished
	entity.queue_free()
