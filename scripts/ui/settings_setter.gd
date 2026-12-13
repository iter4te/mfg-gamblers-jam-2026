extends Node


func _on_screen_shakes_toggled(toggled_on: bool) -> void:
	Global.screenShakes = toggled_on


func _on_music_slider_value_changed(value: float) -> void:
	Global.musicVolume = value


func _on_sfx_slider_value_changed(value: float) -> void:
	Global.sfxVolume = value
	
