extends ColorRect


func _process(delta: float) -> void:
	color = color.lerp(Color(color.r, color.b, color.g, 0.0), delta * 10.0)
