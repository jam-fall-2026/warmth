extends Control

@onready var label: Label = $Label


func _input(event: InputEvent) -> void:
	if event.is_action_pressed(&"accept"):
		if label.max_lines_visible < 4:
			label.max_lines_visible += 1
		else:
			get_tree().change_scene_to_file("res://arena.tscn")
