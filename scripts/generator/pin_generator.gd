@tool
extends Node2D 
class_name PinGenerator

# For using this generator you only need to place this scene the place where you wanna place the pins
# and at start it will generate it

enum PachinkoShape {
	SQUARE,
	TRIANGLE
}

@export var pin: PackedScene:
	set(value):
		pin = value
		refresh()
@export var shape: PachinkoShape = PachinkoShape.SQUARE: ## Defines the shape of the generation
	set(value):
		shape = value
		refresh()
@export var pinWidth = 15: ## Defines how many pins are horizontally This one only works if the shape == PachinkoShape.SQUARE
	set(value):
		pinWidth = value
		refresh()
@export var pinHeight = 6: ## Defines how many pins are vertically
	set(value):
		pinHeight = value
		refresh()
@export var pinHorizontalPadding = 150: ## Defines how separated is each pin from each other horizontally
	set(value):
		pinHorizontalPadding = value
		refresh()
@export var pinVerticalPaddding = 150: ## Defines how separated is each pin from each other vertically
	set(value):
		pinHorizontalPadding = value
		refresh()
@export var pinSectionShift = 75: ## This one only works if the shape == PachinkoShape.SQUARE
	set(value):
		pinSectionShift = value
		refresh()

var children = []

## Instantiates a singular pin
func place_pin(x: float, y: float) -> void:
	var instance: Node2D = pin.instantiate()
	instance.position = Vector2(x, y)
	children.append(instance)
	add_child(instance)

func generate_pins_square() -> void:
	for y in range(pinHeight):
		for x in range(pinWidth):
			var shift = pinSectionShift * 0.5
			if y % 2 == 0:
				shift = pinSectionShift * -0.5
			
			place_pin(x * pinHorizontalPadding + shift, y * pinVerticalPaddding)

func generate_pins_triangle() -> void:
	for y in range(pinHeight):
		for x in range(ceil(pinHeight - y)):
			
			place_pin(x * pinHorizontalPadding + y * pinHorizontalPadding * 0.5, y * pinHorizontalPadding)

func draw_pins_square() -> void:
	for y in range(pinHeight):
		for x in range(pinWidth):
			var shift = pinSectionShift * 0.5
			if y % 2 == 0:
				shift = pinSectionShift * -0.5
			
			draw_circle(Vector2(x * pinHorizontalPadding + shift, y * pinVerticalPaddding), 37.05, Color.STEEL_BLUE, true)

func draw_pins_triangle() -> void:
	for y in range(pinHeight):
		for x in range(ceil(pinHeight - y)):
			
			draw_circle(Vector2(x * pinHorizontalPadding + y * pinHorizontalPadding * 0.5, y * pinHorizontalPadding), 37.05, Color.STEEL_BLUE, true)


func refresh() -> void:
	for child: Node2D in children:
		child.queue_free()
		remove_child(child)
	children.clear()
	
	if shape == PachinkoShape.SQUARE:
		generate_pins_square()
	else:
		generate_pins_triangle()

func _ready() -> void:
	refresh()
