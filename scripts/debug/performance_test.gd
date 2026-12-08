extends Node2D

@export var ball: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	generate_balls()

func generate_ball():
	var instantiated_ball := ball.instantiate()
	instantiated_ball.position = Vector2(randf_range(700,-700), randf_range(400,-700) - 1000)
	add_child(instantiated_ball)

func generate_balls():
	for i in range(2000):
		generate_ball()
