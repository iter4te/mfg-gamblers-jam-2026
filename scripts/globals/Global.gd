extends Node

#This is the general, global script; if you want to 
#move its contents elsewhere for better organization,
#feel free to do so.

signal stop_music

var musicVolume = 1.0
var sfxVolume = 1.0
var screenShakes = true


const MUSIC_BUS_INDEX = 1
const SFX_BUS_INDEX = 2

func _process(_delta: float) -> void:
	AudioServer.set_bus_volume_linear(MUSIC_BUS_INDEX, musicVolume)
	AudioServer.set_bus_volume_linear(SFX_BUS_INDEX, sfxVolume)
	

#var money:int = 10

#func get_parsed_money() -> String:
#	return Parsers.parse_money(money)
