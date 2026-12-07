@tool
class_name RichTextTypewriteEffect
extends RichTextEffect

var bbcode: String = "typewrite"

#I didn't make this code, I just modified it
#Credits to: https://forum.godotengine.org/t/the-appearance-of-text-with-animation/58567/3

var data = {}

var visible_characters: int = -1:
	set(new_value):
		visible_characters = new_value
		# Clean up the data if we are showing less characters than before
		if visible_characters < 0:
			data.clear()
		else:
			for data_range in data.keys():
				if data_range.x > visible_characters:
					data.erase(data_range)


func _process_custom_fx(char_fx: CharFXTransform) -> bool:
	var delta = Engine.get_main_loop().root.get_process_delta_time()
	
	if visible_characters < 0: 
		return true
	
	var starting_y = float(char_fx.env.get('start', -10))
	var speed = float(char_fx.env.get('speed', 250))

	var char_range = char_fx.range

	# get the char data, set the default data if not available
	var char_data = data.get(char_range, {
		"offset_y": starting_y,
		"end": char_fx.transform,
		"finished": false
	})

	var finished = char_data.get("finished", false)

	# if not finished then update the offset_x until it reaches 0
	# update the char_fx values with that
	if not finished:
		var offset_y = char_data.get('offset_y', starting_y)
		offset_y = move_toward(offset_y, 0, delta * speed)
		if offset_y >= 0:
			offset_y = 0
			char_data['finished'] = true

		char_fx.offset.y = -floor(offset_y)
		char_fx.color.a = remap(offset_y, starting_y, 0, 0.0, 1.0)

		char_data['offset_y'] = offset_y

	# update the data dictionary
	data[char_range] = char_data

	return true
