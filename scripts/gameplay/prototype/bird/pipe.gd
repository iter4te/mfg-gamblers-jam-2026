extends Node2D

const SPEED = 200.0
var velocity: Vector2 = Vector2.ZERO

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("ui_up", "ui_down")
	var friction = 1.5 if direction == 0 else 1.0
	
	
	velocity.y = move_toward(velocity.x, direction * SPEED, delta * SPEED * friction)
	position += velocity
