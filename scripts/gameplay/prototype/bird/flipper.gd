extends Area2D

@export_range(-1, 1, 1) var direction = -1


func _on_body_entered(body: Node2D) -> void:
	if body is not ChunkyBird:
		return
	
	body.autoMoveDir = direction
