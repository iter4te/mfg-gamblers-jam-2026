extends RigidBody2D
class_name PachinkoBall

# I don't reaally like how this is integrated in the Ball Script
# Later I am going to make this mechanic separated from the main Ball Script
# (So please if you want to add a script to this ball, like a mechanic or function
# de-attach this script and add a new one)

@export var maxImpulse = 900
@export var grabbable: bool = false
@export var waitTime: float = 0.45
@onready var pointer: Sprite2D = Sprite2D.new()
@onready var cooldown: Timer = Timer.new()
@onready var raycast: RayCast2D = RayCast2D.new()


var held: bool = false
var bufferedHeld = false
var storedClickPos: Vector2
var impulseMultiplier = 1.0

var interactedPinAmount = 0

func _ready() -> void:
	var random_number:int = randi_range(1, 1000)
	if random_number < 900:
		$Sprite2D.show()
	else:
		$Sprite2D2.show()

	if not grabbable:
		return
	
	cooldown.one_shot = true
	cooldown.wait_time = waitTime
	pointer.texture = preload("uid://ct3ydkdno83er")
	pointer.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	pointer.offset.y = -15
	add_child(pointer)
	move_child(pointer, 0)
	add_child(cooldown)
	add_child(raycast)


func _process(_delta: float) -> void:
	if global_position.y > 1500:
		queue_free()
		return
	
	if not grabbable:
		return
	if not held and not bufferedHeld:
		pointer.visible = false
		return
	if not cooldown.is_stopped():
		return
	
	var currentClickPos: Vector2 = get_viewport().get_mouse_position()
	var difference: Vector2 = storedClickPos - currentClickPos
	var impulse: float = clamp(difference.length(), -maxImpulse, maxImpulse)
	
	# Probably this pointer texture should be replaced with something prettier
	pointer.visible = true
	pointer.rotation = currentClickPos.angle_to_point(storedClickPos) + PI * 0.5 - rotation
	pointer.scale.y = impulse * 2.5 / maxImpulse


func _physics_process(_delta: float) -> void:
	raycast.rotation = -rotation

# I don't really know if I should use this function but anyways it works rn so idk
func _unhandled_input(event: InputEvent) -> void:
	if not grabbable: return
		
	if event.is_action_pressed("grab") and not held:
		grab()
		held = cooldown.is_stopped()
		bufferedHeld = not cooldown.is_stopped()
	
	if event.is_action_released("grab") and (held or bufferedHeld):
		if cooldown.is_stopped():
			release()
			held = false
		
		bufferedHeld = false



func grab():
	# When grabs it stored the mouse where is was clicked
	storedClickPos = get_viewport().get_mouse_position()

func release():
	if storedClickPos == null: 
		return
	
	var currentClickPos: Vector2 = get_viewport().get_mouse_position()
	# then, gets the difference between the stored position on where the mouse clicked and the current position of the mouse
	var difference: Vector2 = storedClickPos - currentClickPos
	# then it calculates the direction by normalizing the difference
	var direction: Vector2 = difference.normalized()
	# after that it limits the impulse to "maxImpulse" using the difference of earlier
	var impulse: float = clamp(difference.length(), -maxImpulse, maxImpulse)
	
	var yReduction = 0.2
	
	if raycast.is_colliding():
		yReduction = 0.45
	
	var dot = direction.dot(Vector2(0, -1))
	var yMul = (1.0 - dot) * yReduction + yReduction
	direction.y *= yMul
	
	
	# then at last it sets the rigid body velocity to the direction and just scaled the direction with the impulse
	linear_velocity = direction * impulse * impulseMultiplier
	cooldown.start()
	
