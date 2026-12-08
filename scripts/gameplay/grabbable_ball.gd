extends RigidBody2D

var held = false


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_released("grab") and held:
		release()
		held = false


func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("grab") and not held:
		grab()
		held = true


func grab():
	pass

func release():
	pass
