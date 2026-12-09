extends Node2D


@export var pin: PackedScene = preload("uid://3gr24jc2ki0r")


func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if not PachinkoPrototype.canPlacePin or not PachinkoPrototype.availablePlots > 0:
		return
	
	if event.is_action_pressed("grab"):
		if Global.money < 5:
			return
		
		Global.money -= 5
		
		var instance = pin.instantiate()
		instance.position = position
		get_parent().add_child(instance)
		queue_free()
		PachinkoPrototype.availablePlots -= 1
	
	if event.is_action_pressed("right_click"):
		if Global.money < 10:
			return
		
		Global.money -= 10
		var instance: PachinkoPin = pin.instantiate()
		instance.position = position
		instance.moneyReward = 2
		get_parent().add_child(instance)
		queue_free()
		PachinkoPrototype.availablePlots -= 1
	
