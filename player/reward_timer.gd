extends Timer

var time: float = 1


func _on_timeout() -> void:
	Stats.add_score(1)
	time = max(time - 0.01, 0.1)
	start(time)
