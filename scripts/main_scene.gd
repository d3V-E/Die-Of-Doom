extends Node2D

@onready var addmenu = $Canvas/Convert
@onready var cplus:TextureButton = $Canvas/Convert/Plus
@onready var cminus:TextureButton = $Canvas/Convert/Minus
@onready var rammv:Sprite2D = $"Canvas/Convert/C RAM icon"
@onready var vrammv:Sprite2D = $"Canvas/Convert/C VRAM icon"
@onready var cpumv:Sprite2D = $"Canvas/Convert/C CPU icon"
@onready var cconf:TextureButton = $Canvas/Convert/Confirm
@onready var roll:TextureButton = $Canvas/Roll



var ramunit:Array[PackedByteArray] = []
var vramunit: Array[ImageTexture] = []
var threadunit := []
var ramchoose = 1
var allocmode = "RAM"
var mode = "NORMAL"
var vramchoose = 0
var cpuchoose = 0

func _ready():
	cplus.pivot_offset = cplus.size / 2
	cminus.pivot_offset = cminus.size / 2
	cconf.pivot_offset = cconf.size / 2
	roll.pivot_offset = roll.size / 2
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
	if allocmode == "VRAM":
		if mode == "NORMAL":
			vramchoose += 1
			$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"
	if allocmode == "CPU":
		if mode == "NORMAL":
			cpuchoose += 1
			$Canvas/Convert/Quantity.text = str(cpuchoose) + " THREADS"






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
				$Canvas/Convert/Quantity.text = str(ramchoose) + " GB"
	if allocmode == "VRAM":
		if mode == "NORMAL":
			if vramchoose > 0:
				vramchoose -= 1
				$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"
	if allocmode == "CPU":
		if mode == "NORMAL":
			if cpuchoose > 0:
				cpuchoose -= 1
				$Canvas/Convert/Quantity.text = str(cpuchoose) + " THREADS"






func _on_confirm_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(cconf , "scale" , Vector2(.9 , .9), .1)





func _on_confirm_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(cconf , "scale" , Vector2(1 , 1), .1)
	if allocmode == "RAM":
		vramalloc()
	elif allocmode == "VRAM":
		cpualloc()
	elif allocmode == "CPU":
		addmenu.visible = false



func vramalloc():
	allocmode = "VRAM"
	rammv.visible = false
	vrammv.visible = true
	cpumv.visible = false
	$"Canvas/Convert/Sub Header".text = "VRAM ALLOCATION"
	if mode == "NORMAL":
		$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"


func cpualloc():
	allocmode = "CPU"
	rammv.visible = false
	vrammv.visible = false
	cpumv.visible = true
	$"Canvas/Convert/Sub Header".text = "CPU ALLOCATION"
	if mode == "NORMAL":
		$Canvas/Convert/Quantity.text = str(cpuchoose) + " THREADS"




func _on_roll_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(roll ,"scale" , Vector2(.9 , .9), .1)





func _on_roll_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(roll , "scale" , Vector2(1 , 1), .1)
