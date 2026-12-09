extends Control

func _ready() -> void:
	$CanvasLayer/AnimationPlayer.animation_finished.connect(func(r: StringName):$CanvasLayer/VBoxContainer/MarginContainer2.show())
	$CanvasLayer/AnimationPlayer.play("start")

func _on_margin_container_2_button_down() -> void:
	get_tree().change_scene_to_file("res://scenes/places/testing.tscn")
