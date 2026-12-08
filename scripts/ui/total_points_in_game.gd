extends Label

const floating_text = preload("uid://cgsd3xav46hiq")
@onready var is_floating_text:bool = false

#This is an implementation of the example floating text.

#a.k.a template

func _process(_delta: float) -> void:
	text = "Money: " + Parsers.parse_money(Global.money)
	if Global.money > 100 and  not is_floating_text or Global.money == 100 and  not is_floating_text:
		generate_floating_text()
		is_floating_text = true

func generate_floating_text() ->void:
	var floating_text_instantiated := floating_text.instantiate()
	floating_text_instantiated.get_node("floating_text").text = "U get 100 points"
	floating_text_instantiated.position = Vector2(size.x, size.y) + Vector2(randf_range(5, 15), randf_range(5, 15))
	add_child(floating_text_instantiated)
