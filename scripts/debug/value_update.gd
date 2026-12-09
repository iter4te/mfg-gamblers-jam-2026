extends RichTextLabel

enum Value {
	MONEY,
	BALLS,
	PLOTS
}

@export var value: Value = Value.MONEY
@onready var storedText = text

func _process(_delta: float) -> void:
	var chosenVar = ""
	
	# no se si godot tiene switch
	if value == Value.MONEY:
		chosenVar = Global.get_parsed_money()
	elif value == Value.BALLS:
		chosenVar = str(PachinkoPrototype.remainingBalls)
	elif value == Value.PLOTS:
		chosenVar = str(PachinkoPrototype.availablePlots)
	
	text = storedText + chosenVar
