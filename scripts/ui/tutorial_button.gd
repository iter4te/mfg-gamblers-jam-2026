extends Node


@onready var transitionNode: BlackScreenTransitionModule = $Transition
@onready var targetScene: PackedScene = preload("uid://hq4p54dsu67o")


func _on_transition_end_transition() -> void:
	get_tree().change_scene_to_packed(targetScene)


func _on_tutorial_button_down() -> void:
	transitionNode.trigger_transition()
