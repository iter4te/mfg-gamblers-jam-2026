extends Camera2D


@export var maxShakeStrength = 45.0
@export var shakeDelta = 8.0 ## How fast the camera shake returns to normal

var shake = 0.0
var shakeTarget: Vector2 = Vector2.ZERO

func shakeCamera() -> void:
	shake = maxShakeStrength

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not Global.screenShakes:
		UiGlobals.shakeNextCamera = false
		return
	
	if UiGlobals.shakeNextCamera:
		shakeCamera()
		UiGlobals.shakeNextCamera = false
	
	offset = shakeTarget
	shakeTarget = shakeTarget.lerp(randomShakeOffset(), shakeDelta * delta)
	#shakeTarget = shakeTarget.lerp(sineShakeOffset(true, false, 24.0) * (maxShakeStrength * 0.05) * shake, shakeDelta * delta)
	shake = lerpf(shake, 0.0, shakeDelta * delta)

func randomShakeOffset() -> Vector2:
	return Vector2(randf_range(-shake, shake), randf_range(-shake, shake))

func sineShakeOffset(horizontal: bool, vertical: bool, shakeSpeed: float) -> Vector2:
	var time = Time.get_unix_time_from_system()
	var x = sin(time * shakeSpeed) if horizontal and not vertical else cos(time)
	var y = sin(time * shakeSpeed)
	if not horizontal:
		x = 0.0
	if not vertical:
		y = 0.0
	
	return Vector2(x, y)
