extends BaseModule
class_name BlackScreenTransitionModule

@onready var timer: Timer = $Timer
@onready var colorRect: ColorRect = $CanvasLayer/ColorRect
@onready var audioPlayer: AudioStreamPlayer = $AudioStreamPlayer

@export var shouldWait = false
@export var playedAnim = false

signal mid_transition
signal end_transition


func trigger_transition() -> void:
	
	lights_out()
	mid_transition.emit()
	audioPlayer.play()
	timer.start()


func lights_out() -> void:
	colorRect.visible = true


func _on_timer_timeout() -> void:
	end_transition.emit()
