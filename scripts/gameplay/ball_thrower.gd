extends Node2D
class_name BallThrower

@export var stretch = 100
@export var ball: PackedScene = preload("uid://hhj3utk51e6a")

@onready var pointer: Sprite2D = Sprite2D.new()
@onready var currentBall: RigidBody2D = ball.instantiate()
var held: bool = false
var hasBall = true

var storedClickPos: Vector2


func _ready() -> void:
	# DO not do what I am doing rn, if you reuse code please make it separated and in a external function
	# I am doing it because this is a prototype
	pointer.texture = preload("uid://ct3ydkdno83er")
	pointer.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	pointer.offset.y = -35
	add_child(pointer)

func _unhandled_input(event: InputEvent) -> void:
	if not hasBall or not PachinkoPrototype.canThrow: 
		return
	
	if event.is_action_pressed("grab") and not held:
		grab()
		held = true
	
	if event.is_action_released("grab") and held:
		release()
		held = false
	
	

func _process(_delta: float) -> void:
	if not held or not hasBall or not PachinkoPrototype.canThrow:
		pointer.visible = false
		return
	
	var currentClickPos: Vector2 = get_viewport().get_mouse_position()
	var difference: Vector2 = storedClickPos - currentClickPos
	var impulse: float = clamp(difference.length(), -stretch, stretch)
	
	pointer.visible = true
	pointer.rotation = currentClickPos.angle_to_point(storedClickPos) + PI * 0.5 - rotation
	pointer.scale.y = impulse * 4.5 / stretch

func grab() -> void:
	if not PachinkoPrototype.canThrow: 
		return
	storedClickPos = get_viewport().get_mouse_position()

func release() -> void:
	if storedClickPos == null or not PachinkoPrototype.canThrow or PachinkoPrototype.remainingBalls <= 0: 
		return
	
	var currentClickPos: Vector2 = get_viewport().get_mouse_position()
	var difference: Vector2 = storedClickPos - currentClickPos
	var direction: Vector2 = difference.normalized()
	var impulse: float = 900
	
	var dot = direction.dot(Vector2(0, -1))
	if dot > 0.0:
		return
	
	
	if not currentBall:
		currentBall = ball.instantiate()
	
	currentBall.linear_velocity = direction * impulse
	add_child(currentBall)
	currentBall = null
	PachinkoPrototype.remainingBalls -= 1
