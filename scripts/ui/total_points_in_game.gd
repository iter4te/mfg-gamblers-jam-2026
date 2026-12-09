extends Label

const floating_text = preload("uid://cgsd3xav46hiq")
@onready var is_floating_text:bool = false
var goal:int = 100
#This is an implementation of the example floating text.

#a.k.a template

func _process(_delta: float) -> void:
	text = "Money: " + Parsers.parse_money(Global.money)
	while Global.money >= goal:
		generate_floating_text()
		goal += 100

func generate_floating_text() ->void:
	var floating_text_instantiated := floating_text.instantiate()
	floating_text_instantiated.get_node("floating_text").text = "U get " + str(Parsers.parse_money(goal)) +" points"
	floating_text_instantiated.position = Vector2(size.x, size.y) + Vector2(randf_range(10, 35), randf_range(-30, 0))
	add_child(floating_text_instantiated)
