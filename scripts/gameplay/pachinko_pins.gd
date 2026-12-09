extends StaticBody2D
class_name PachinkoPin

@export var hit_sound: AudioStream

@onready var animPlayer: AnimationPlayer = $AnimationPlayer
@onready var audioStreamer: AudioStreamPlayer = $AudioStreamPlayer
var sprites: Array[Sprite2D]
var soundPlaying: bool = false
var multiplier = 1.0
var moneyReward = 1


func _ready() -> void:
<<<<<<< Updated upstream
	sprites = [
		$alternative,
		$alternative2
	]
	
	var random_number: int = randi_range(1, sprites.size())
	sprites[random_number - 1].show()
	audioStreamer.finished.connect(on_finish)
=======
	var random_number:int = randi_range(1, 2)
	if random_number == 1:
		$alternative.show()
	if random_number == 2:
		$alternative2.show()

>>>>>>> Stashed changes

func _physics_process(_delta: float) -> void:
	pass

func _on_area_2d_area_entered(area: Area2D) -> void:
	if not area.is_in_group("ball"):
		return
	
	if soundPlaying:
		return
	
	on_ball_collision()
	var pachinkoBall: PachinkoBall = area.get_parent()
	pachinkoBall.interactedPinAmount += 1
	
	animPlayer.play("pin collision")
	soundPlaying = true
	audioStreamer.stream = hit_sound
	audioStreamer.pitch_scale = randf_range(0.67, 1.1)
	audioStreamer.volume_db = randf_range(-17, -12)
	audioStreamer.play()

func on_ball_collision() -> void:
	Global.money += ceil(moneyReward * multiplier)

func on_finish() -> void:
	await get_tree().create_timer(0.2).timeout 
	soundPlaying = false
