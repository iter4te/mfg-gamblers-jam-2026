extends Control
class_name UiPopUp

var lerpSize = 0.0
var lerpTarget = 1.0
@onready var rect := $MarginContainer/ColorRect

func refresh_popups() -> void:
	if UiGlobals.currentTriggeredPopUp != null and UiGlobals.currentTriggeredPopUp != self:
		UiGlobals.currentTriggeredPopUp.close_popup()
		UiGlobals.currentTriggeredPopUp = self
	else:
		UiGlobals.currentTriggeredPopUp = self

func _ready() -> void:
	offset_transform_enabled = true
	refresh_popups()

func close_popup() -> void:
	lerpTarget = 0.0

func reopen_popup() -> void:
	lerpTarget = 1.0
	refresh_popups()

func _process(delta: float) -> void:
	if lerpTarget <= 0.0 and lerpSize <= 0.001:
		queue_free()
		return
	
	offset_transform_scale = Vector2(lerpSize, lerpSize)
	rect.color.a = lerpSize
	lerpSize = lerp(lerpSize, lerpTarget, delta * 10.0)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("escape"):
		close_popup()
