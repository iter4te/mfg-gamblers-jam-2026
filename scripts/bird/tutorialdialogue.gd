extends RichTextLabel
@onready var label: RichTextLabel = self
@onready var thump: AudioStreamPlayer = $Thump 
var dialogue = [
	"Hey its me. The bird. Go on, press space and make me fly.",
	"Nothing happened... press harder?",
	"listen. I ate an entire bakery. I am a circle now.",
	"gravity wins. you are the pipes now. do the work for me >:c",
	"use up and down arrow keys to move the vertical pipes and use left and right arrow keys to move the horizontal pipes! Play around for a bit, then press space to end tutorial."
]
var index = 0;
# Called when the node enters the scene tree for the first time.
func _ready():
	label.text = dialogue[index]



func nextdialogue():
	if index + 1 < dialogue.size():
		index += 1
		label.text = dialogue[index]
	else:
		get_tree().change_scene_to_file("res://scenes/ui/title_screen.tscn")


func _unhandled_input(event):
	if event is InputEventKey and event.keycode == KEY_SPACE:
		if event.pressed and not event.is_echo():
			thump.play()
			nextdialogue();
