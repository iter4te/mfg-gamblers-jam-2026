@tool
extends MarginContainer

# Hi, this is my "custom" button "node", I made it because I wanted to have RichText inside a button cause... uhhh, why not?
# you can use this the signals for using it "like" a button


@export var text := ""

### This value is the distance between the text and the button, you can make any of this numbers higher for making the button chunkier
### But I recommend using the Custom Minimum Size if you want to make the button taller
@export var buttonPadding: Vector4i = Vector4i(8, 2, 8, 2)

@onready var labelContainer: MarginContainer = $MarginContainer
@onready var label: RichTextLabel = $MarginContainer/RichTextLabel
@onready var button: Button = $Button

signal button_up()
signal button_down()
signal pressed()

var tween: Tween

func _ready() -> void:
	button.button_up.connect(_button_up)
	button.button_down.connect(_button_down)
	button.pressed.connect(_pressed)
	offset_transform_enabled = true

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


func tween_thing(x: float, y: float) -> void:
	if tween and tween.is_running():
		tween.kill()
	
	tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_BACK)
	tween.tween_property(self, "offset_transform_scale:x", x, 0.25)
	tween.tween_property(self, "offset_transform_scale:y", y, 0.25)

func _on_mouse_entered() -> void:
	
	tween_thing(1.05, 1.05)


func _on_mouse_exited() -> void:
	tween_thing(1.0, 1.0)



func _on_gui_input(event: InputEvent) -> void:
	
	if event.is_action_pressed("grab"):
		tween_thing(0.97, 0.97)
	elif event.is_action_released("grab"):
		tween_thing(1.0, 1.0)
