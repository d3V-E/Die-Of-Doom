extends Node2D

@onready var addmenu = $Canvas/Convert
@onready var cplus:TextureButton = $Canvas/Convert/Plus
@onready var cminus:TextureButton = $Canvas/Convert/Minus
@onready var rammv:Sprite2D = $"Canvas/Convert/C RAM icon"
@onready var vrammv:Sprite2D = $"Canvas/Convert/C VRAM icon"
@onready var cpumv:Sprite2D = $"Canvas/Convert/C CPU icon"
@onready var cconf:TextureButton = $Canvas/Convert/Confirm




var ramunit:Array[PackedByteArray] = []
var vramunit: Array[ImageTexture] = []
var threadunit := []
var ramchoose = 1
var allocmode = "RAM"
var mode = "NORMAL"

func _ready():
	cplus.pivot_offset = cplus.size / 2
	cminus.pivot_offset = cminus.size / 2
	cconf.pivot_offset = cconf.size / 2
	addmenu.visible = true
	ramalloc()



func addram(cram: int):
	var ramunitc := PackedByteArray()
	ramunitc.resize(cram * 1024 * 1024)
	ramunitc.fill(1)
	ramunit.append(ramunitc)



func addvram(vram: int):
	var vramunitc := int(sqrt(vram * 262144))
	var imgload := Image.create(vramunitc , vramunitc , false , Image.FORMAT_RGBA8)
	imgload.fill(Color.WHITE)
	var load2 := ImageTexture.create_from_image(imgload)
	vramunit.append(load2)



func addthread(threads: int):
	for x in threads:
		var y = Thread.new()
		y.start(equ)
		threadunit.append(y)

func equ():
	var t :float = 1
	while true:
		t = sin(t) * cos(t) + 1



func ramalloc():
	allocmode = "RAM"
	rammv.visible = true
	vrammv.visible = false
	cpumv.visible = false
	$"Canvas/Convert/Sub Header".text = "RAM ALLOCATION"
	if mode == "NORMAL":
		$Canvas/Convert/Quantity.text = str(ramchoose) + " GB"





func _on_plus_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(cplus , "scale" , Vector2(.9 , .9), .1)





func _on_plus_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(cplus , "scale" , Vector2(1 , 1), .1)
	if allocmode == "RAM":
		if mode == "NORMAL":
			ramchoose += 1
			$Canvas/Convert/Quantity.text = str(ramchoose) + " GB"






func _on_minus_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(cminus , "scale" , Vector2(.9 ,.9), .1)






func _on_minus_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(cminus , "scale" , Vector2(1 , 1), .1)
	if allocmode == "RAM":
		if mode == "NORMAL":
			if ramchoose > 0:
				ramchoose -= 1
				$Canvas/Convert/Quantity.TEXT = str(ramchoose) + " GB"






func _on_confirm_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(cconf , "scale" , Vector2(.9 , .9), .1)





func _on_confirm_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(cconf , "scale" , Vector2(1 , 1), .1)
	if mode == "RAM":
		vramalloc()



func vramalloc():
	mode = "VRAM"
