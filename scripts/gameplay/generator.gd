extends Node2D

@export var ball: PackedScene

func _ready() -> void:
	generate_balls()


func generate_balls():
	var instantiated_ball := ball.instantiate()
	instantiated_ball.position = Vector2.ZERO + Vector2(randf_range(500,-500), 0)
	add_child(instantiated_ball)
	await get_tree().create_timer(randf_range(0.5, 0.15)).timeout
	generate_balls()
