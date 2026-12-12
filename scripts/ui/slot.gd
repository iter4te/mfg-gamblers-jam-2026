@tool
extends PanelContainer



@onready var rect: TextureRect = TextureRect.new()
@export_range(0, 2, 1) var data: int = 0

@export var texture: Texture2D:
	set(value):
		texture = value
		if rect and rect.is_node_ready():
			rect.texture = texture

func _ready() -> void:
	rect.texture = texture
	rect.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(rect)

func _get_drag_data(_at_position: Vector2) -> Variant:
	if not texture:
		return
	rect.texture = texture
	
	set_drag_preview(rect.duplicate())
	return texture


func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("grab"):
		PachinkoPrototype.currentMode = data
