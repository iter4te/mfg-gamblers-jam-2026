extends Node

@export var target: Container
@export var packedScene: PackedScene

var lastScene: UiPopUp


func _on_settings_button_down() -> void:
	pass


func _on_settings_pressed() -> void:
	if lastScene != null:
		if lastScene.lerpTarget <= 0.0:
			lastScene.reopen_popup()
		else:
			lastScene.close_popup()
		return
	
	lastScene = packedScene.instantiate()
	target.add_child(lastScene)


func _on_credits_pressed() -> void:
	if lastScene != null:
		if lastScene.lerpTarget <= 0.0:
			lastScene.reopen_popup()
		else:
			lastScene.close_popup()
		return
	
	lastScene = packedScene.instantiate()
	target.add_child(lastScene)


func _on_rich_text_button_pressed() -> void:
	if lastScene != null:
		if lastScene.lerpTarget <= 0.0:
			lastScene.reopen_popup()
		else:
			lastScene.close_popup()
		return
	
	lastScene = packedScene.instantiate()
	target.add_child(lastScene)
