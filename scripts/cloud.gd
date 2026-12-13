@tool
extends Node2D


@export var speed = 20.0
@export var forcedVariant: Sprite2D
@onready var possibleVariants: Array[Sprite2D] = [
	$Variant0,
	$Variant1
]

func _ready():
	var dir = true
	if randi() % 2:
		dir = false    
	
	speed = randf_range(35, 50) * -1 if not dir else 1.0
	if forcedVariant != null:
		return
	
	var chosenVariant = possibleVariants[randi_range(0, possibleVariants.size() - 1)]
	chosenVariant.show()

func _process(delta):
	if Engine.is_editor_hint():
		return
	
	position.x += speed * delta
	if position.x > get_viewport_rect().size.x + 200:
		position.x = -200
	
