extends CharacterBody2D
class_name ChunkyBird


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@onready var startingPoint: Vector2 = position
@onready var sprite: Sprite2D = $TetoPlush

@export_range(-1, 1, 1) var autoMoveDir = 1
@export var autoMove = true

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	var direction := Input.get_axis("ui_left", "ui_right")
	if autoMove:
		direction = autoMoveDir
	var friction = 1.5 if direction == 0 else 1.0
	
	velocity.x = move_toward(velocity.x, direction * SPEED, delta * (SPEED * 0.25) * friction)
	move_and_slide()


func _process(_delta: float) -> void:
	sprite.rotation = -deg_to_rad(startingPoint.x - position.x)
