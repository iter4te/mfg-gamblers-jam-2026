extends Node2D
class_name Movable

enum MoveDirection {
	HORIZONTAL,
	VERTICAL
}

var startingPos: Vector2 = position
var velocity: Vector2 = Vector2.ZERO
@export var moveDirection = MoveDirection.VERTICAL
@export var maxDirection = 350.0
@export var moveSpeed = 300.0
@export var isPlayerControlled = true

var open = false

func _physics_process(delta: float) -> void:
	if not isPlayerControlled:
		return
	
	var direction := Input.get_axis("ui_up", "ui_down")
	
	if moveDirection == MoveDirection.HORIZONTAL:
		direction = Input.get_axis("ui_left", "ui_right")
	
	
	velocity = velocity.move_toward(Vector2.ZERO, delta * moveSpeed)
	if moveDirection == MoveDirection.VERTICAL:
		velocity.y += direction * moveSpeed * delta
		if not Bird.allowVerticalUp and velocity.y < 0:
			velocity.y = 0
		if not Bird.allowVerticalDown and velocity.y > 0:
			velocity.y = 0
	elif moveDirection == MoveDirection.HORIZONTAL:
		velocity.x += direction * moveSpeed * delta
	
	
	position = (position + velocity).clamp(Vector2(startingPos.x - maxDirection, startingPos.y - maxDirection), Vector2(startingPos.x + maxDirection, startingPos.y + maxDirection))
	if position.x <= startingPos.x - maxDirection or position.x >= startingPos.x + maxDirection:
		velocity.x = 0.0
	if position.y <= startingPos.y - maxDirection or position.y >= startingPos.y + maxDirection:
		velocity.y = 0.0


func on_button_process(delta: float) -> void:
	position.y += delta * 200
