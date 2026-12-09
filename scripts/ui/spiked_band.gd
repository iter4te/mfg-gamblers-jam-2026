@tool
extends ColorRect


enum Facing {
	LEFT,
	RIGHT
}

@onready var spikes: TextureRect = $Spikes
@export var facing: Facing = Facing.LEFT

# Called when the node enters the scene tree for the first time.
func _process(_delta: float) -> void:
	var mul = 1
	if facing == Facing.RIGHT:
		mul = -1
		spikes.flip_h = true
	else: 
		spikes.flip_h = false
	
	spikes.offset_transform_position.x = -32 * mul
