extends CharacterBody2D
class_name ChunkyBird


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@onready var sprite: Sprite2D = $TetoPlush
@onready var birdSprite: AnimatedSprite2D = $BirdSprite

@onready var audioPlayer: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var camera: Camera2D = $Camera2D
@onready var bounceRaycast: RayCast2D = $BounceRaycast
@onready var noUpSquishingRay: RayCast2D = $NoUpSquishing
@onready var noDownSquishingRay: RayCast2D = $NoDownSquishing

@export_range(-1, 1, 1) var autoMoveDir = 1
@export var autoMove = true
@export var maxFallHeightUntilReset = 800
@export var rollFramesAmount: int = 8
@export var disableCamera = false

@onready var startingPoint: Vector2 = position

var movedDistance = 0.0

var checkpoint = startingPoint

var prevPos: Vector2
var prevVelocity: Vector2 = Vector2.ZERO
var prevAccel: Vector2 = Vector2.ZERO

var isOnMovablePlatform = false


func _physics_process(delta: float) -> void:
	if position.y > maxFallHeightUntilReset or Input.is_action_just_pressed("restart"):
		goToCheckpoint()
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	var inputDir := Input.get_axis("ui_left", "ui_right")
	var direction := inputDir
	if autoMove:
		direction = autoMoveDir
	
	if bounceRaycast.is_colliding():
		if bounceRaycast.get_collider() is BouncyPlatform and prevVelocity.y > 0.0:
			velocity.y = prevVelocity.y * -1
			var platform: BouncyPlatform = bounceRaycast.get_collider()
			platform.doBoing(self)
		
		if bounceRaycast.get_collider() is MovablePlatform:
			var platform: MovablePlatform = bounceRaycast.get_collider()
			platform.canMove = true
			isOnMovablePlatform = true
			direction = 0
			
			if platform.is_valid_movement(ceil(inputDir)):
				direction = inputDir
		else:
			isOnMovablePlatform = false
	elif %BounceRaycast2.is_colliding():
		if %BounceRaycast2.get_collider() is BouncyPlatform and prevVelocity.y > 0.0:
			velocity.y = prevVelocity.y * -1
			var platform: BouncyPlatform = %BounceRaycast2.get_collider()
			platform.doBoing(self)
		
		if %BounceRaycast2.get_collider() is MovablePlatform:
			var platform: MovablePlatform = %BounceRaycast2.get_collider()
			platform.canMove = true
			isOnMovablePlatform = true
			direction = 0
			
			if platform.is_valid_movement(ceil(inputDir)):
				direction = inputDir
		else:
			isOnMovablePlatform = false
	elif %BounceRaycast3.is_colliding():
		if %BounceRaycast3.get_collider() is BouncyPlatform and prevVelocity.y > 0.0:
			velocity.y = prevVelocity.y * -1
			var platform: BouncyPlatform = %BounceRaycast3.get_collider()
			platform.doBoing(self)
		
		if %BounceRaycast3.get_collider() is MovablePlatform:
			var platform: MovablePlatform = %BounceRaycast3.get_collider()
			platform.canMove = true
			isOnMovablePlatform = true
			direction = 0
			
			if platform.is_valid_movement(ceil(inputDir)):
				direction = inputDir
		else:
			isOnMovablePlatform = false
	else:
		isOnMovablePlatform = false
	
	var friction = 1.5 if direction == 0 else 1.0
	velocity.x = move_toward(velocity.x, direction * SPEED, delta * (SPEED * 0.25) * friction)
	Bird.allowVerticalDown = not noUpSquishingRay.is_colliding()
	
	move_and_slide()
	
	var acceleration = velocity - prevVelocity ## Unused but still here in case we need it
	
	if prevVelocity.y > velocity.y and prevVelocity.y > 100 and is_on_floor():
		thump()
	
	if prevPos == null:
		prevPos = position
	
	movedDistance += position.x - prevPos.x
	
	prevPos = position
	prevVelocity = velocity
	prevAccel = acceleration


func _process(_delta: float) -> void:
	var rads = -deg_to_rad(movedDistance)
	
	sprite.rotation = rads
	birdSprite.frame = -ceili(rads * (rollFramesAmount * 0.15)) % (rollFramesAmount - 1)
	
	if disableCamera and camera != null and not camera.is_queued_for_deletion():
		camera.queue_free()

func thump() -> void:
	UiGlobals.shakeNextCamera = true
	audioPlayer.stream = preload("uid://beuxhe83b6ki5")
	audioPlayer.pitch_scale = randf_range(0.8, 1.2)
	audioPlayer.play()

func goToCheckpoint() -> void:
	position = checkpoint

func end():
	$CanvasLayer/TextureRect.show()
	$CanvasLayer/TextureRect2.show()
	$CanvasLayer/Confetti.trigger_confetti()
	$CanvasLayer/Confetti2.trigger_confetti()
	$CanvasLayer/Confetti3.trigger_confetti()
	$CanvasLayer/Confetti4.trigger_confetti()
	$CanvasLayer/Confetti5.trigger_confetti()
	$CanvasLayer/Confetti6.trigger_confetti()
	$CanvasLayer/Confetti7.trigger_confetti()
	Global.stop_music.emit()
	$AudioStreamPlayer.play()
	$AudioStreamPlayer2.play()
