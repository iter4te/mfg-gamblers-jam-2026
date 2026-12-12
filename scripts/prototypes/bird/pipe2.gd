extends Node2D
class_name Movable

enum MoveDirection {
	HORIZONTAL,
	VERTICAL
}

enum TUBE_way{
	TOP,
	BOTTOM,
	BOTH
}

@onready var tube_up: Node2D = $"tube up"
@onready var tube_down: Node2D = $"tube down"
@onready var collision_shape_2d_2: CollisionShape2D = $StaticBody2D/CollisionShape2D2
@onready var collision_shape_2d: CollisionShape2D = $StaticBody2D/CollisionShape2D

var startingPos: Vector2 = position
var velocity: Vector2 = Vector2.ZERO
@export var moveDirection = MoveDirection.VERTICAL
@export var maxDirection = 350.0
@export var moveSpeed = 300.0
@export var isPlayerControlled = true
@export var tube_way:TUBE_way = TUBE_way.BOTH


var open = false

func _ready() -> void:
	if tube_way == TUBE_way.BOTH:
		tube_up.show()
		tube_down.show()
		collision_shape_2d.show()
		collision_shape_2d_2.show()
	elif tube_way == TUBE_way.TOP:
		tube_up.show()
		collision_shape_2d_2.show()
	elif tube_way == TUBE_way.BOTTOM:
		tube_down.show()
		collision_shape_2d.show()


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
