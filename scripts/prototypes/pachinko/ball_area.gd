extends Area2D

var tween: Tween
@onready var basePos: Vector2 = position
@export var travelDistance = 500
@export var speed = 1.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tween = create_tween().set_loops()
	tween.tween_property(self, "position:x", basePos.x + travelDistance, speed)
	tween.tween_property(self, "position:x", basePos.x, speed)

func _on_body_entered(body: Node2D) -> void:
	if body is not PachinkoBall:
		return
	
	Global.money += 2 + ceil(1.5 * body.interactedPinAmount)
	body.queue_free()
