extends Node2D
class_name BallThrower

@export var stretch = 100
@export var ball: PackedScene = preload("uid://hhj3utk51e6a")

@onready var currentBall: RigidBody2D
var held: bool = false
var hasBall = true

var storedClickPos: Vector2


func _unhandled_input(event: InputEvent) -> void:
	if not PachinkoPrototype.canThrow: 
		return
	
	if event.is_action_pressed("launch"):
		release()

func release() -> void:
	if storedClickPos == null or not PachinkoPrototype.canThrow or PachinkoPrototype.remainingBalls <= 0: 
		return
	
	var impulse: float = 900
	
	
	for i in range(450):
		var instance = ball.instantiate()
		instance.position = Vector2(randf_range(-550, 550), randf_range(-300, 0))
		instance.linear_velocity = Vector2(randf_range(-0.45, 0.45), 1.0) * impulse * randf_range(0.8, 1.2)
		add_child(instance)
	
	PachinkoPrototype.remainingBalls -= 1
	
	
