extends RichTextLabel

@onready var startText = text

func _process(_delta: float) -> void:
	text = startText + str(Engine.get_frames_per_second())
