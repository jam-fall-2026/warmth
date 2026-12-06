extends Node

const SPAWN_RADIUS = 1800

@export var player: Node2D

@export var snooligan_timer_curve: Curve
@export var bluest_elf_timer_curve: Curve
@export var icy_long_legs_timer_curve: Curve

@onready var game_timer: Timer = $GameTimer
@onready var bluest_elf_timer: Timer = $BluestElfTimer
@onready var snooligan_timer: Timer = $SnooliganTimer
@onready var icy_long_legs_timer: Timer = $IcyLongLegsTimer


func _ready() -> void:
	start_timer(bluest_elf_timer, bluest_elf_timer_curve)
	start_timer(snooligan_timer, snooligan_timer_curve)
	start_timer(icy_long_legs_timer, icy_long_legs_timer_curve)


func spawn(uid: String) -> void:
	var node = load(uid).instantiate()
	node.position = random_pos()
	add_sibling(node)


func random_pos() -> Vector2:
	return player.position + Vector2.from_angle(randf_range(0, TAU)) * SPAWN_RADIUS


func start_timer(timer: Timer, curve: Curve) -> void:
	if not curve: return
	timer.start(curve.sample(1 - game_timer.time_left / game_timer.wait_time))


func _on_bluest_elf_timer_timeout() -> void:
	spawn("uid://udkpadjidlhy")
	start_timer(bluest_elf_timer, bluest_elf_timer_curve)


func _on_snooligan_timer_timeout() -> void:
	var variations: Dictionary[String, float] = {"uid://cmkdqcdxcpyap": .7, "uid://d2hwslefru5q6": .1, "uid://brifat1vm0vfx": .1, "uid://bh368hlp4ik7l": .1}
	var rng = RandomNumberGenerator.new()
	var loaded_uid: String = variations.keys()[rng.rand_weighted(variations.values())]
	spawn(loaded_uid)
	
	start_timer(snooligan_timer, snooligan_timer_curve)


func _on_icy_long_legs_timer_timeout() -> void:
	var variations: Dictionary[String, float] = {"uid://b48korhpkuxjt": .7, "uid://b0m44ta1vcxi2": .1, "uid://bxu53yp3fx5d8": .1, "uid://dghrdltnycpot": .1}
	var rng = RandomNumberGenerator.new()
	var loaded_uid: String = variations.keys()[rng.rand_weighted(variations.values())]
	spawn(loaded_uid)
	
	start_timer(icy_long_legs_timer, icy_long_legs_timer_curve)
