extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body is ChunkyBird:
		body.end()
		await get_tree().create_timer(5).timeout
		get_tree().call_deferred("change_scene_to_file", "res://scenes/ui/title_screen.tscn")
