extends RigidBody2D

# I don't reaally like how this is integrated in the Ball Script
# Later I am going to make this mechanic separated from the main Ball Script
# (So please if you want to add a script to this ball, like a mechanic or function
# de-attach this script and add a new one)

@export var maxImpulse = 900
@export var grabbable: bool = false

var held: bool = false
var storedClickPos: Vector2
var impulseMultiplier = 1.0


# I don't really know if I should use this function but anyways it works rn so idk
func _unhandled_input(event: InputEvent) -> void:
	if not grabbable:
		return
	
	if event.is_action_pressed("grab") and not held:
		grab()
		held = true
	
	if event.is_action_released("grab") and held:
		release()
		held = false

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
	
	# then at last it sets the rigid body velocity to the direction and just scaled the direction with the impulse
	linear_velocity = direction * impulse * impulseMultiplier
	
