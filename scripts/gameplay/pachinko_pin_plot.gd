extends Node2D


@export var pin: PackedScene = preload("uid://3gr24jc2ki0r")


func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("grab"):
		var instance = pin.instantiate()
		instance.position = position
		get_parent().add_child(instance)
		queue_free()
