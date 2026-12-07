@tool
extends MarginContainer

# Hi, this is my "custom" button "node", I made it because I wanted to have RichText inside a button cause... uhhh, why not?
# You can adjust

@export var text := ""
@export var buttonPadding: Vector4i = Vector4i(4, 2, 4, 2)

@onready var labelContainer: MarginContainer = $MarginContainer
@onready var label: RichTextLabel = $MarginContainer/RichTextLabel
@onready var button: Button = $Button

signal button_up()
signal button_down()
signal pressed()

func _ready() -> void:
	button.button_up.connect(_button_up)
	button.button_down.connect(_button_down)
	button.pressed.connect(_pressed)

func _process(_delta):
	container_override("margin_left", buttonPadding.x)
	container_override("margin_top", buttonPadding.y)
	container_override("margin_right", buttonPadding.z)
	container_override("margin_bottom", buttonPadding.w)
	
	label.text = text
	label.custom_minimum_size = custom_minimum_size
	button.custom_minimum_size = custom_minimum_size

func container_override(override: String, value: int):
	labelContainer.add_theme_constant_override(override, value)

func _button_up():
	button_up.emit()

func _button_down():
	button_down.emit()

func _pressed():
	pressed.emit()
