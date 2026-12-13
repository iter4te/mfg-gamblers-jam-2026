extends Node2D

@onready var audioPlayer := $Intro/AudioStreamPlayer

func _ready() -> void:
	audioPlayer.play()
