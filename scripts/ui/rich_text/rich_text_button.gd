@tool
extends MarginContainer

# Hi, this is my "custom" button "node", I made it because I wanted to have RichText inside a button cause... uhhh, why not?
# you can use this the signals for using it "like" a button

### This value is the distance between the text and the button, you can make any of this numbers higher for making the button chunkier
### But I recommend using the Custom Minimum Size if you want to make the button taller
@export var buttonPadding: Vector4i = Vector4i(8, 2, 8, 2)

@onready var labelContainer: MarginContainer = $MarginContainer
@onready var label: RichTextLabel = $MarginContainer/RichTextLabel
@onready var button: Button = $Button

@export var text := ""
@export var shakeScreen = false
@export var fontSize: int = 16:
	set(value):
		fontSize = value
		if label == null: return
		label.add_theme_font_size_override("normal_font_size", fontSize)
@export var font: FontFile:
	set(value):
		font = value
		if label == null: return
		label.push_font(font)
		label.add_theme_font_override("normal_font", font)

signal button_up()
signal button_down()
signal pressed()

var pressing = false
var resizeLerp = 1.0
var rotationLerp = 0.0
var sineTime: float = 0.0

func _ready() -> void:
	button.button_up.connect(_button_up)
	button.button_down.connect(_button_down)
	button.pressed.connect(_pressed)
	offset_transform_enabled = true
	
	if font != null:
		label.push_font(font)
		label.add_theme_font_override("normal_font", font)
	label.add_theme_font_size_override("normal_font_size", fontSize)

func container_override(override: String, value: int):
	labelContainer.add_theme_constant_override(override, value)

func _button_up():
	button_up.emit()
	pressing = false

func _button_down():
	button_down.emit()
	pressing = true

func _pressed():
	pressed.emit()
	resizeLerp = 0.96

func _on_button_pressed() -> void:
	_pressed()

func _on_button_button_up() -> void:
	_button_up()


func _on_button_button_down() -> void:
	_button_down()

func _process(delta: float):
	container_override("margin_left", buttonPadding.x)
	container_override("margin_top", buttonPadding.y)
	container_override("margin_right", buttonPadding.z)
	container_override("margin_bottom", buttonPadding.w)
	
	label.text = text
	label.custom_minimum_size = custom_minimum_size
	button.custom_minimum_size = custom_minimum_size
	render_anims(delta)
	
	offset_transform_scale = Vector2(resizeLerp, resizeLerp)
	sineTime = sineTime + delta * 0.1
	sineTime = fmod(sineTime, PI * 0.5)

func render_anims(delta: float) -> void: 
	var hovering = button.is_hovered()
	
	var sizeTarget = 1.05 if hovering else 1.0
	sizeTarget = 0.96 if pressing else sizeTarget
	
	resizeLerp = lerp(resizeLerp, sizeTarget, delta * 20.0)
	
