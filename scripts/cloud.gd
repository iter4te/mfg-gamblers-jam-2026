extends Sprite2D


@export var speed = 20.0
# Called when the node enters the scene tree for the first time.
func _ready():
	speed = randf_range(-50, 50)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	position.x += speed * delta
	if position.x > get_viewport_rect().size.x + 200:
		position.x = -200
