extends Timer


func _on_timeout() -> void:
	Stats.add_score(1)
