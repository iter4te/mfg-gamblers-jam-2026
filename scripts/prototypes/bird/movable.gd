extends Node2D


enum MoveDirection {
	HORIZONTAL,
	VERTICAL
}

<<<<<<< HEAD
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
=======
@onready var startingPos: Vector2 = position

>>>>>>> 20a4fb5c83f94c7b0c19b559afebeb3551836b8c
@export var moveDirection = MoveDirection.VERTICAL
@export var maxDirection = 350.0
@export var moveSpeed = 300.0
@export_category("Button Interaction Properties")
@export var isPlayerControlled = true
<<<<<<< HEAD
@export var tube_way:TUBE_way = TUBE_way.BOTH

=======
@export var invertOpeningDirection = false
@export var maxOpeningRange: float = 200
@export var antiCrushingLength: float = 82.0
>>>>>>> 20a4fb5c83f94c7b0c19b559afebeb3551836b8c

var open = false
var antiCrushRay: RayCast2D = RayCast2D.new()
var velocity: Vector2 = Vector2.ZERO


func _ready() -> void:
	if isPlayerControlled:
		return
	
	var x = antiCrushingLength * get_invert_value()
	var y = antiCrushingLength * -get_invert_value()
	
	var offset = Vector2((x if moveDirection == MoveDirection.HORIZONTAL else 0.0), (y if moveDirection == MoveDirection.VERTICAL else 0.0))
	antiCrushRay.target_position = offset
	add_child(antiCrushRay)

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

func _on_button_interactable_module_pressing(delta: float) -> void:
	var target = startingPos
	var mul = get_invert_value()
	if moveDirection == MoveDirection.VERTICAL:
		target.y += maxOpeningRange * mul
	else:
		target.x += maxOpeningRange * mul
	
	if antiCrushRay.is_colliding() and antiCrushRay.get_collider() is ChunkyBird:
		return
	position = position.move_toward(target, moveSpeed * delta)


func _on_button_interactable_module_unpressing(delta: float) -> void:
	var target = startingPos
	
	position = position.move_toward(target, moveSpeed * delta)


func get_invert_value() -> float:
	return -1 if invertOpeningDirection else 1
