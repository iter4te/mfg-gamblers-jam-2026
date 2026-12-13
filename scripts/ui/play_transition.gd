extends Node


var triggerTransition = false
@export var targetScene = preload("uid://gqkg7lmjjob5")
@onready var rect := $"../../../../../CanvasLayer/ColorRect"

func _on_play_button_down() -> void:
	triggerTransition = true
	rect.mouse_filter = rect.MOUSE_FILTER_STOP


func _process(delta: float) -> void:
	var color: Color = rect.color
	
	if not triggerTransition:
		return
	rect.color = color.lerp(Color(color.r, color.b, color.g, 1.0), delta * 10.0)
	if rect.color.a >= 0.999:
			get_tree().change_scene_to_packed(targetScene)
