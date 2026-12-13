extends AudioStreamPlayer


func _ready() -> void:
	Global.stop_music.connect(stop)
