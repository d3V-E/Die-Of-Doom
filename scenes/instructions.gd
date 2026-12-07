extends Node2D

@onready var b:TextureButton = $CanvasLayer/Back
@onready var n:TextureButton = $CanvasLayer/Next
@onready var s3 = $"CanvasLayer/1"
@onready var nor = $CanvasLayer/Normal
@onready var h = $CanvasLayer/Hard
@onready var nm = $CanvasLayer/NM
@onready var et = $CanvasLayer/ET

var page = 1


func _ready():
	b.pivot_offset = b.size / 2
	n.pivot_offset = n.size / 2
	updatepage()





func _on_back_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(b , "scale" , Vector2(.9 , .9), .1)





func _on_back_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(b , "scale" , Vector2(1 , 1), .1)
	page -= 1
	if page == 0:
		get_tree().change_scene_to_file("res://scenes/main_scene.tscn")
	updatepage()





func _on_next_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(n , "scale" , Vector2(.9 ,.9), .1)





func _on_next_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(n , "scale" , Vector2(1 , 1), .1)
	page += 1
	updatepage()



func updatepage():
	if page == 1:
		n.visible = true
		s3.visible = false
		nor.visible = false
		h.visible = false
		nm.visible = false
		et.visible = false
		$CanvasLayer/Text.text = "In this game you use your system resources to get more chances to roll to get a high score
This game utilizes your
-CPU THREADS
-RAM
-VRAM (Present in your GPU)"
	elif page == 2:
		n.visible = true
		s3.visible = false
		nor.visible = true
		h.visible = true
		nm.visible = true
		et.visible = true
		$CanvasLayer/Text.text = "The more system resource you can allocate to the game = a higher playing time
More the resources then you can choose any difficulty you want
Disclaimer is present as a warning
Monitor your device when playing to prevent crashes"
	elif page == 3:
		s3.visible = true
		n.visible = true
		nor.visible = false
		h.visible = false
		nm.visible = false
		et.visible = false
		$CanvasLayer/Text.text = "There are 6 die faces which indicates each load
- +1 Load
- +2 Load
- +3 Load
- -1 Load
- -2 Load
- Safe"
	elif page == 4:
		n.visible = true
		s3.visible = false
		nor.visible = true
		h.visible = true
		nm.visible = true
		et.visible = true
		$CanvasLayer/Text.text = "LOADS
Normal = +1 , +2 , +3 loads
Hard = +2 , +3 , +4 loads 
Nightmare = +3 , +4 , +5 loads
Extreme = +4 , +5 , +6 loads"
	elif page == 5:
		n.visible = false
		s3.visible = false
		nor.visible = false
		h.visible = false
		et.visible = false
		nm.visible = false
		$CanvasLayer/Text.text = "The white button in the right corner when chooing difficulty is the test mode that doesnt usse system resources
In test mode high score is not counted and the indicators wont change
In normal or other difficulty modes depending on the resources allocated it will show how full it is or empty using 3 colors
Green = almost free
Yellow = Half Full
Red = Almost full"
