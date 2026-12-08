extends Node2D

#This scene is used to show instances where 
#there are multipliers, or sudden additions to points or money.
@onready var write_velocity:float = 0.30
@onready var floating_text: Label = $floating_text
@onready var floating_text_leght = floating_text.text.length()

func _ready() -> void:
	floating_text.visible_characters = 0
	label_generation()


#This code generates the spoken text letter by letter.
#the generation speed increases with the number of letters—provided
#that the count doesn't exceed a certain minimum speed threshold. 
#There is also a similar process that determines how long the text 
#remains on screen: the more letters there are, the longer it stays.

func label_generation():
	if write_velocity - floating_text_leght/10 <= 0.04:
		write_velocity -= floating_text_leght/10
	write_velocity - floating_text_leght
	for i in floating_text_leght:
		$AnimationPlayer.play("floating_text_generation")
		floating_text.visible_characters +=1
		await get_tree().create_timer(write_velocity).timeout
	await get_tree().create_timer(0.8 + floating_text_leght/14).timeout
	for i in floating_text_leght:
		$AnimationPlayer.play("floating_text_generation")
		floating_text.visible_characters -=1
		await get_tree().create_timer(write_velocity).timeout
	queue_free()
