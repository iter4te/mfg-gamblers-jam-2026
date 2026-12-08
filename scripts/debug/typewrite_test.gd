@tool
extends RichTextLabel

# I don't think this code should be used in its current state
# also the Timer node is giving a warning about making the time way too low
# The typing sound comes from the game Five nights at Frickbears 3, I put it just for testing tho

@onready var audio: AudioStreamPlayer = $AudioStreamPlayer

@export var waitTime: float = 150

var previousMul = 1.0
var typeTime = Time.get_unix_time_from_system() * 1000
var typewrite_effect: RichTextTypewriteEffect

func _ready() -> void:
	if Engine.is_editor_hint(): return
	
	clip_contents = false

	typewrite_effect = RichTextTypewriteEffect.new()
	custom_effects.clear()
	install_effect(typewrite_effect)
	visible_characters = 0
	

func _process(_delta: float) -> void:
	if Engine.is_editor_hint(): return
	
	var currentTime: float = Time.get_unix_time_from_system() * 1000
	
	while currentTime - typeTime >= waitTime * previousMul:
		typeTime += waitTime * previousMul
		
		var storedMul = previousMul
		previousMul = add_letter()
		if visible_characters <= 1: 
			previousMul = storedMul
		print(previousMul)
	
	typewrite_effect.visible_characters = visible_characters


func add_letter() -> float:
	if Engine.is_editor_hint(): return 1.0
	if get_visible_characters() >= get_parsed_text().length(): 
		return 1.0
	
	audio.pitch_scale = randf_range(0.9, 1.1)
	
	var mul = 1.0
	var noBbcodeText = get_parsed_text()
	var num = get_visible_characters() - 1
	
	if num >= noBbcodeText.length():
		return mul
	
	var character = noBbcodeText[num]
	if DialogueTimingRules.charTimings.has(character):
		mul = DialogueTimingRules.charTimings.get(character)
	
	audio.play()
	set_visible_characters(get_visible_characters() + 1)
	return mul
	

func _on_timer_timeout() -> void:
	pass
