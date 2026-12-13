@tool
extends Movable
class_name Pipe

enum TUBE_way{
	TOP,
	BOTTOM,
	BOTH
}

@onready var tube_up: Node2D = $"tube up"
@onready var tube_down: Node2D = $"tube down"
@onready var collision_shape_2d_2: CollisionShape2D = $StaticBody2D/CollisionShape2D2
@onready var collision_shape_2d: CollisionShape2D = $StaticBody2D/CollisionShape2D

@export var tube_way:TUBE_way = TUBE_way.BOTH
@export var isVariant = false



func _process(_delta: float) -> void:
	if tube_way == TUBE_way.BOTH:
		tube_up.show()
		tube_down.show()
		collision_shape_2d.show()
		collision_shape_2d_2.show()
	elif tube_way == TUBE_way.TOP:
		tube_up.show()
		tube_down.hide()
		collision_shape_2d.hide()
		collision_shape_2d.disabled = true
		collision_shape_2d_2.show()
		
	elif tube_way == TUBE_way.BOTTOM:
		tube_up.hide()
		tube_down.show()
		collision_shape_2d.show()
		collision_shape_2d_2.hide()
		collision_shape_2d_2.disabled = true
