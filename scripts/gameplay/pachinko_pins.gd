extends StaticBody2D

@export var hit_sound: AudioStream
var a_sound_is_playing:bool = false

func _ready() -> void:
	var random_number:int = randi_range(1, 3)
	if random_number == 1:
		$Sprite2D.show()
	if random_number == 2:
		$Sprite2D2.show()
	if random_number == 3:
		$Sprite2D3.show()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if not area.is_in_group("ball"):
		return
	if area.is_in_group("ball") and not a_sound_is_playing:
		Global.money += 1
		$AnimationPlayer.play("pin collision")
		a_sound_is_playing = true
		var audiostreamer:AudioStreamPlayer = $AudioStreamPlayer
		audiostreamer.stream = hit_sound
		audiostreamer.pitch_scale = randf_range(0.67, 1.1)
		audiostreamer.volume_db = randf_range(-17, -12)
		audiostreamer.play()
		audiostreamer.finished.connect(func() ->void:
						await get_tree().create_timer(0.2).timeout 
						a_sound_is_playing = false)
		
