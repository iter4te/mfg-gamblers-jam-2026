extends StaticBody2D

@export var hit_sound: AudioStream
var a_sound_is_playing:bool = false

func _on_area_2d_area_entered(area: Area2D) -> void:
	if not area.is_in_group("ball"):
		return
	$AnimationPlayer.play("pin collision")
	if area.is_in_group("ball") and not a_sound_is_playing:
		a_sound_is_playing = true
		var audiostreamer:AudioStreamPlayer = $AudioStreamPlayer
		audiostreamer.stream = hit_sound
		audiostreamer.pitch_scale = randf_range(0.67, 1)
		audiostreamer.volume_db = randf_range(-13, -5)
		audiostreamer.play()
		audiostreamer.finished.connect(func() ->void:
						await get_tree().create_timer(0.2).timeout 
						a_sound_is_playing = false)
		
