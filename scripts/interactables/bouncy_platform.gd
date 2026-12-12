extends StaticBody2D
class_name BouncyPlatform

func doBoing(_player: ChunkyBird):
	$AudioStreamPlayer.pitch_scale = randf_range(0.85, 1.25)
	$AudioStreamPlayer.volume_db = randf_range(-9,-2)
	$AudioStreamPlayer.play()
