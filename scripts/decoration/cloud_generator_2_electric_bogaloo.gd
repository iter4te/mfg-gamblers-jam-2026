extends Node2D

@export var minClouds = 4
@export var maxClouds = 7

@export var cloudScene: PackedScene

func _ready() -> void:
	var cloudAmount: int = randi_range(minClouds, maxClouds)
	for i in range(cloudAmount):
		var cloud: Node2D = cloudScene.instantiate()
		var viewSize = get_viewport_rect().size
		cloud.position = Vector2(randf_range(0.0, viewSize.x), randf_range(0.0, viewSize.y))
		add_child(cloud)
