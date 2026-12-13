@tool
extends Node2D


@export var speed = 20.0
@export var forcedVariant: Sprite2D
@onready var possibleVariants: Array[Sprite2D] = [
	$Variant0,
	$Variant1
]

func _ready():
	speed = randf_range(-50, 50)
	if forcedVariant != null:
		return
	
	var chosenVariant = possibleVariants[randi_range(0, possibleVariants.size() - 1)]
	chosenVariant.show()

func _process(delta):
	position.x += speed * delta
	if position.x > get_viewport_rect().size.x + 200:
		position.x = -200
