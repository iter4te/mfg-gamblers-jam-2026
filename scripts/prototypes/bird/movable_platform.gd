@tool
extends AnimatableBody2D
class_name MovablePlatform

enum LockSide {
	LEFT,
	RIGHT
}

@export var moveSpeed = 300.0
@export var maxTravelDistance = 500.0
@export var lockSide = LockSide.LEFT
@onready var startingPos: Vector2 = position
var canMove = false

var velocity = Vector2.ZERO

func _physics_process(delta: float) -> void:
	velocity = velocity.move_toward(Vector2.ZERO, delta * moveSpeed)
	if not canMove:
		return
	
	var direction := Input.get_axis("ui_left", "ui_right")
	velocity.x += direction * moveSpeed * delta
	var value = position + velocity
	if value.x > startingPos.x and lockSide == LockSide.RIGHT:
		value.x = startingPos.x
	if value.x < startingPos.x and lockSide == LockSide.LEFT:
		value.x = startingPos.x
	
	var travel = maxTravelDistance
	
	if value.x > startingPos.x + travel:
		value.x = startingPos.x + travel
	if value.x < startingPos.x - travel:
		value.x = startingPos.x - travel
	
	position = value
	consume_movement()


func _draw() -> void:
	if not Engine.is_editor_hint():
		return
	
	var travel = maxTravelDistance * get_mul()
	
	draw_line(Vector2.ZERO, Vector2(travel, 0.0), Color.TEAL, 8.0)
	draw_circle(Vector2(travel, 0.0), 16.0, Color.TEAL)

func get_mul() -> float:
	return -1 if lockSide == LockSide.RIGHT else 1

func consume_movement() -> void:
	canMove = false

func can_go_left() -> bool:
	var value = position + velocity
	
	if value.x < startingPos.x and lockSide == LockSide.LEFT:
		return false
	
	var travel = maxTravelDistance
	
	if value.x < startingPos.x - travel:
		return false
	
	return true

func can_go_right() -> bool:
	var value = position + velocity
	
	if value.x > startingPos.x and lockSide == LockSide.RIGHT:
		return false
	
	var travel = maxTravelDistance
	
	if value.x > startingPos.x + travel:
		return false
	
	return true

func is_valid_movement(direction: float) -> bool:
	if direction <= -1 and can_go_left():
		return false
	if direction >= 1 and can_go_right():
		return false
	
	return true
