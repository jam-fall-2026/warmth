extends Node

signal hp_changed(value: int)

@export var entity: CharacterBody2D
@export var movement_component: Node
@export var attack_component: Node
@export var animation_component: AnimationPlayer
@export var max_hp: int

@onready var hp: int = max_hp : set = _set_hp

var is_dead: bool = false

func _set_hp(hp_value : int) -> void:
	hp = hp_value
	hp_changed.emit(hp_value)
	if hp <= 0 and !is_dead:
		die()

func die() -> void:
	is_dead = true
	movement_component.speed = 0
	if attack_component:
		attack_component.disabled = true
	entity.get_node("CollisionShape2D").disabled = true
	if animation_component:
		animation_component.active = false
	
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(entity, "modulate:a", 0, 1)
	Stats.add_score(10 * max_hp)
	await tween.finished
	$"../DropComponent".trigger()
	entity.queue_free()
