@tool
extends RichTextLabel

var developers: Array[String] = [
	"abluefroggo (Artist, Developer)",
	"Oranger (Developer, Composer)",
	"realflayer (Developer)",
	"Yeah / or (Artist)",
	"iter4te (Developer)",
	"Nathan_Krakops (Ideas and idea organization)",
	"JCleo2 (Artist)"
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var devs = developers
	var string = "Game made by: \n"
	
	for i in range(developers.size()):
		var num = randi_range(0,devs.size()-1)
		var dev = devs[num]
		devs.erase(dev)
		string += "- [wave]" + dev + "[/wave]\n"
	
	string += "\n" + "Thanks for playing!"
	text = string
	
