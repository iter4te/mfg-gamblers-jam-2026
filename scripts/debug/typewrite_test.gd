@tool
extends RichTextLabel

# I don't think this code should be used in its current state
# also the Timer node is giving a warning about making the time way too low
# The typing sound comes from the game Five nights at Frickbears 3, I put it just for testing tho

@onready var timer: Timer = $Timer
@onready var timerWait = 0.015
@onready var audio: AudioStreamPlayer = $AudioStreamPlayer

var typewrite_effect: RichTextTypewriteEffect

func _ready() -> void:
	if Engine.is_editor_hint(): return
	
	clip_contents = false

	typewrite_effect = RichTextTypewriteEffect.new()
	custom_effects.clear()
	install_effect(typewrite_effect)
	visible_characters = 0
	timer.start()
	

func _process(_delta: float) -> void:
	if Engine.is_editor_hint(): return
	
	typewrite_effect.visible_characters = visible_characters


func _on_timer_timeout() -> void:
	if Engine.is_editor_hint(): return
	if not timer.is_stopped(): return
	if visible_characters >= text.length(): 
		return
	
	audio.pitch_scale = randf_range(0.9, 1.1)
	
	var mul = 1.0
	var noBbcodeText = get_parsed_text()
	var num = visible_characters - 1
	if num >= noBbcodeText.length():
		num = noBbcodeText.length() - 1
		print("something weird is going on: ", noBbcodeText.length(), " visible_characters: ", visible_characters)
		return
	var character = noBbcodeText[num]
	if DialogueTimingRules.charTimings.has(character):
		mul = DialogueTimingRules.charTimings.get(character)
	
	audio.play()
	timer.start(timerWait * mul)
	visible_characters += 1
	
