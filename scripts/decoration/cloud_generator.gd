extends Node2D

@export var randomCloudChange = 0.6
@export var cloudScene: PackedScene

func _on_timer_timeout() -> void:
	if randf_range(0.0, 1.0) > randomCloudChange:
		var cloud = cloudScene.instantiate()
		cloud.position = Vector2(randf_range(-50, 50), randf_range(-1000, 1000))
		add_child(cloud)
