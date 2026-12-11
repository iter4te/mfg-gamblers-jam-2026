extends Node2D


@export var pin: PackedScene = preload("uid://3gr24jc2ki0r")
var lastPin: PachinkoPin


func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if not PachinkoPrototype.canPlacePin or not PachinkoPrototype.availablePlots > 0:
		return
	if not event.is_action_pressed("grab"):
		return
	
	if (PachinkoPrototype.currentMode == 1 or PachinkoPrototype.currentMode == 2) and not lastPin:
		var instance: PachinkoPin = pin.instantiate()
		instance.position = position
		if PachinkoPrototype.currentMode == 2:
			instance.moneyReward = 2
		lastPin = instance
		get_parent().add_child(instance)
		PachinkoPrototype.availablePlots -= 1
	
	if PachinkoPrototype.currentMode == 0 and lastPin:
		lastPin.queue_free()
		lastPin = null
		print("mal")
	
	
