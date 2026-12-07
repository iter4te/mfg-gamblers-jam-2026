extends Control

@export var subviewport_node: SubViewport


func _ready():
	mouse_filter = Control.MOUSE_FILTER_PASS

func _unhandled_input(event: InputEvent):
	if event is InputEventMouse:
		event.position *= Vector2(Vector2(subviewport_node.size) / size)
	subviewport_node.push_input(event)
