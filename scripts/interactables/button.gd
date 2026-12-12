extends Area2D

@export var holdTrigger = false
@export var movables: Array[Node2D]
var pressed = false

func _on_body_shape_entered(_body_rid: RID, _body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	pressed = true


func _on_body_shape_exited(_body_rid: RID, _body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	if not holdTrigger:
		pressed = false


func _physics_process(delta: float) -> void:
	for node in movables:
		if is_instance_valid("node"):
			var nodeChildren = node.get_children()
			
			for child in nodeChildren:
				if child is not ButtonInteractableModule: continue
				if not pressed:
					child.process_unpress(delta)
				else:
					child.process_press(delta)
