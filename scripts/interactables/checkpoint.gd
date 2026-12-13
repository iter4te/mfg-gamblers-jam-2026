extends Node2D

var triggered = false
@onready var flagSprite: Sprite2D = $Flag

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is not ChunkyBird:
		return
	
	triggered = true
	body.checkpoint = position
	$Confetti.trigger_confetti()

func _process(delta: float) -> void:
	if not triggered:
		return
	
	flagSprite.rotation = lerp(flagSprite.rotation, 0.0, delta * 10.0)
	
