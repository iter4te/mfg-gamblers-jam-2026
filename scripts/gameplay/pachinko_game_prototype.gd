extends Node2D


enum GameState {
	PLACING,
	THROWING,
	SHOP
}

@onready var pinGen: PinGenerator = $PinGenerator
@onready var thrower: BallThrower = $BallThrower 

var currentState: GameState = GameState.PLACING

func _ready() -> void:
	Global.money += 20

func _process(_delta: float) -> void:
	PachinkoPrototype.canPlacePin = currentState == GameState.PLACING
	PachinkoPrototype.canThrow = currentState == GameState.THROWING
	
	if PachinkoPrototype.availablePlots > 0:
		go_to_state(GameState.PLACING)
	elif PachinkoPrototype.remainingBalls > 0:
		go_to_state(GameState.THROWING)
	else:
		refill()
		go_to_state(GameState.THROWING)

func refill() -> void:
	PachinkoPrototype.availablePlots = 4
	PachinkoPrototype.remainingBalls = 1

func go_to_state(state: GameState) -> void:
	if currentState == state:
		return
	
	currentState = state


func _on_margin_container_pressed() -> void:
	PachinkoPrototype.availablePlots = 0
