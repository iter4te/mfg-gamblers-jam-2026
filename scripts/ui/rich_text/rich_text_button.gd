@tool
extends MarginContainer

# Hi, this is my "custom" button "node", I made it because I wanted to have RichText inside a button cause... uhhh, why not?
# you can use this the signals for using it "like" a button


@export var text := ""
@export var shakeScreen = false

### This value is the distance between the text and the button, you can make any of this numbers higher for making the button chunkier
### But I recommend using the Custom Minimum Size if you want to make the button taller
@export var buttonPadding: Vector4i = Vector4i(8, 2, 8, 2)

@onready var labelContainer: MarginContainer = $MarginContainer
@onready var label: RichTextLabel = $MarginContainer/RichTextLabel
@onready var button: Button = $Button

signal button_up()
signal button_down()
signal pressed()

var scaleTween: Tween
var hovered = false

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
	
	if button.is_hovered() and not hovered:
		hovered = true
		tween_thing(scaleTween, 1.05, 1.05, 0.05)
	elif not button.is_hovered() and hovered:
		hovered = false
		tween_thing(scaleTween, 1.0, 1.0, 0.1)

func container_override(override: String, value: int):
	labelContainer.add_theme_constant_override(override, value)

func _button_up():
	button_up.emit()

func _button_down():
	button_down.emit()

func _pressed():
	pressed.emit()


func tween_thing(tween: Tween, x: float, y: float, speed: float) -> void:
	if tween and tween.is_running():
		tween.kill()
	
	tween = create_tween().set_ease(Tween.EASE_OUT_IN)
	tween.tween_property(self, "offset_transform_scale:x", x, speed)
	tween.parallel().tween_property(self, "offset_transform_scale:y", y, speed)


func _on_button_gui_input(event: InputEvent) -> void:
	var tween = scaleTween
	var currentTarget = 1.05 if button.is_hovered() else 1.0
	
	if tween and tween.is_running():
		tween.kill()
	
	if event.is_action_released("grab"):
	
		tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_BACK)
		tween.tween_property(self, "offset_transform_scale:x", currentTarget, 0.2)
		tween.parallel().tween_property(self, "offset_transform_scale:y", currentTarget, 0.2)
		return
	
	if not event.is_action_pressed("grab"): 
		return
	
	if shakeScreen:
		UiGlobals.shakeNextCamera = true
	
	tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_BACK)
	tween.tween_property(self, "offset_transform_scale:x", 0.99, 0.08)
	tween.parallel().tween_property(self, "offset_transform_scale:y", 0.99, 0.08)
	var parallel = tween.parallel()
	parallel.set_trans(Tween.TRANS_BOUNCE)
	parallel.tween_property(self, "offset_transform_rotation", deg_to_rad(2.5), 0.05)
	parallel.tween_property(self, "offset_transform_rotation", 0.0, 0.2)
