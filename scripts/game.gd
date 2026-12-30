extends Node2D


@onready var inst:TextureButton = $Canvas/Diff/Int
@onready var addmenu = $Canvas/Convert
@onready var cplus:TextureButton = $Canvas/Convert/Plus
@onready var cminus:TextureButton = $Canvas/Convert/Minus
@onready var rammv:Sprite2D = $"Canvas/Convert/C RAM icon"
@onready var vrammv:Sprite2D = $"Canvas/Convert/C VRAM icon"
@onready var cpumv:Sprite2D = $"Canvas/Convert/C CPU icon"
@onready var cconf:TextureButton = $Canvas/Convert/Confirm
@onready var ftg = $Canvas/Diff/Te


@onready var roll:TextureButton = $Canvas/Roll
@onready var animat:AnimationPlayer = $"Canvas/Background/Background Animation"
@onready var f1:Sprite2D = $"Canvas/1"
@onready var f2:Sprite2D = $"Canvas/2"
@onready var f3:Sprite2D = $"Canvas/3"
@onready var f4:Sprite2D = $"Canvas/4"
@onready var f5:Sprite2D = $"Canvas/5"
@onready var f6:Sprite2D = $"Canvas/6"
@onready var rollctext:RichTextLabel = $"Canvas/Roll Counter"
@onready var hstt:RichTextLabel = $"Canvas/High Score Counter"
@onready var g1 = $Canvas/CpuIcon/Greenc
@onready var y1 = $Canvas/CpuIcon/Greenc2
@onready var r1 = $Canvas/CpuIcon/Greenc3

@onready var g2 = $Canvas/RamIcon/Greenr
@onready var y2 = $Canvas/RamIcon/Greenr2
@onready var r2 = $Canvas/RamIcon/Greenr3

@onready var g3 = $Canvas/GpuIcon/Greenv
@onready var y3 = $Canvas/GpuIcon/Greenv2
@onready var r3 = $Canvas/GpuIcon/Greenv3

@onready var cpui = $Canvas/CpuIcon
@onready var rami = $Canvas/RamIcon
@onready var vrami = $Canvas/GpuIcon

@onready var info = $Canvas/Info
@onready var gback = $Canvas/BackgroundOp1
@onready var stats = $Canvas/Stats

@onready var statui = $"Canvas/Stats UI"

@onready var closrst = $"Canvas/Stats UI/Close"
@onready var n = $Canvas/Diff/Normal
@onready var h = $Canvas/Diff/Hard
@onready var nm = $Canvas/Diff/NM
@onready var et = $Canvas/Diff/ET
@onready var df = $Canvas/Diff


const save_path = "user://userdata.save"

var ramunit:Array[PackedByteArray] = []
var vramunit: Array[ImageTexture] = []
var threadunit := []
var ramchoose = 1
var allocmode = "RAM"
var mode = "NORMAL"
var vramchoose = 0
var cpuchoose = 0
var highroll = 0
var currentroll = 0
var currentvram = 0
var currentram = 0
var currentcpu = 0
var sthread = false
var stag1 = false
var stag2 = false
var stag3 = false



signal highroll_changed

func save_data():
	var data = {
		"highroll" : highroll
	}
	var file = FileAccess.open(save_path , FileAccess.WRITE)
	file.store_var(data)
	file.close()



func load_data():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path , FileAccess.READ)
		var data = file.get_var()
		file.close()
		if typeof(data) == TYPE_DICTIONARY:
			highroll = data.get("highroll" , 0)
	else:
		save_data()





func _ready():
	load_data()
	info.text = ""
	hstt.text = "-HIGH SCORE = " + str(highroll)
	cplus.pivot_offset = cplus.size / 2
	cminus.pivot_offset = cminus.size / 2
	n.pivot_offset = n.size / 2
	h.pivot_offset = h.size / 2
	nm.pivot_offset = nm.size / 2
	et.pivot_offset = et.size / 2
	stats.pivot_offset = stats.size / 2
	inst.pivot_offset = inst.size / 2
	ftg.pivot_offset = ftg.size / 2
	cconf.pivot_offset = cconf.size / 2
	roll.pivot_offset = roll.size / 2
	closrst.pivot_offset = closrst.size / 2
	df.visible = true
	gback.visible = false
	addmenu.visible = true
	hmainui()
	ramalloc()




func addram(cram: int):
	var ramunitc := PackedByteArray()
	ramunitc.resize(cram * 1024 * 1024)
	ramunitc.fill(1)
	ramunit.append(ramunitc)



func addvram(vram: int):
	@warning_ignore("integer_division")
	var vac := int(vram / 16)
	if vac < 1:
		vac = 1
	for za in range(vac):
		var imgload := Image.create(2048, 2048 , false , Image.FORMAT_RGBA8)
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
	while sthread != true:
		t = sin(t) * cos(t) + 1



func ramalloc():
	allocmode = "RAM"
	rammv.visible = true
	vrammv.visible = false
	cpumv.visible = false
	$"Canvas/Convert/Sub Header".text = "RAM ALLOCATION"
	if mode == "NORMAL":
		$Canvas/Convert/Quantity.text = str(ramchoose) + " GB"
	if mode == "HARD":
		$Canvas/Convert/Quantity.text = str(ramchoose) + " GB"
	if mode == "NM":
		$Canvas/Convert/Quantity.text = str(ramchoose) + " GB"
	if mode == "ET":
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
		if mode == "HARD":
			ramchoose += 2
			$Canvas/Convert/Quantity.text = str(ramchoose) + " GB"
		if mode == "NM":
			ramchoose += 3
			$Canvas/Convert/Quantity.text = str(ramchoose) + " GB"
		if mode == "ET":
			ramchoose += 4
			$Canvas/Convert/Quantity.text = str(ramchoose) + " GB"
	if allocmode == "VRAM":
		if mode == "NORMAL":
			vramchoose += 1
			$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"
		if mode == "HARD":
			vramchoose += 2
			$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"
		if mode == "NM":
			vramchoose += 3
			$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"
		if mode == "ET":
			vramchoose += 4
			$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"
	if allocmode == "CPU":
		if mode == "NORMAL":
			cpuchoose += 1
			$Canvas/Convert/Quantity.text = str(cpuchoose) + " THREADS"
		if mode == "HARD":
			cpuchoose += 2
			$Canvas/Convert/Quantity.text = str(cpuchoose) + " THREADS"
		if mode == "NM":
			cpuchoose += 3
			$Canvas/Convert/Quantity.text = str(cpuchoose) + " THREADS"
		if mode == "ET":
			cpuchoose += 3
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
		if mode == "HARD":
			if ramchoose > 1:
				ramchoose -= 2
				$Canvas/Convert/Quantity.text = str(ramchoose) + " GB"
		if mode == "NM":
			if ramchoose > 2:
				ramchoose -= 3
				$Canvas/Convert/Quantity.text = str(ramchoose) + " GB"
		if mode == "ET":
			if ramchoose > 3:
				ramchoose -= 4
				$Canvas/Convert/Quantity.text = str(ramchoose) + " GB"
	if allocmode == "VRAM":
		if mode == "NORMAL":
			if vramchoose > 0:
				vramchoose -= 1
				$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"
		if mode == "HARD":
			if vramchoose > 1:
				vramchoose -= 2
				$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"
		if mode == "NM":
			if vramchoose > 2:
				vramchoose -= 3
				$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"
		if mode == "ET":
			if vramchoose > 3:
				vramchoose -= 4
				$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"
	if allocmode == "CPU":
		if mode == "NORMAL":
			if cpuchoose > 0:
				cpuchoose -= 1
				$Canvas/Convert/Quantity.text = str(cpuchoose) + " THREADS"
		if mode == "HARD":
			if cpuchoose > 1:
				cpuchoose -= 2
				$Canvas/Convert/Quantity.text = str(cpuchoose) + " THREADS"
		if mode == "NM":
			if cpuchoose > 2:
				cpuchoose -= 3
				$Canvas/Convert/Quantity.text = str(cpuchoose) + " THREADS"
		if mode == "ET":
			if cpuchoose > 3:
				cpuchoose -= 4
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
		smainui()



func vramalloc():
	allocmode = "VRAM"
	rammv.visible = false
	vrammv.visible = true
	cpumv.visible = false
	$"Canvas/Convert/Sub Header".text = "VRAM ALLOCATION"
	if mode == "NORMAL":
		$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"
	if mode == "HARD":
		$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"
	if mode == "NM":
		$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"
	if mode == "ET":
		$Canvas/Convert/Quantity.text = str(vramchoose) + " GB"


func cpualloc():
	allocmode = "CPU"
	rammv.visible = false
	vrammv.visible = false
	cpumv.visible = true
	$"Canvas/Convert/Sub Header".text = "CPU ALLOCATION"
	if mode == "NORMAL":
		$Canvas/Convert/Quantity.text = str(cpuchoose) + " THREADS"
	if mode == "HARD":
		$Canvas/Convert/Quantity.text = str(cpuchoose) + " THREADS"
	if mode == "NM":
		$Canvas/Convert/Quantity.text = str(cpuchoose) + " THREADS"
	if mode == "ET":
		$Canvas/Convert/Quantity.text = str(cpuchoose) + " THREADS"




func _on_roll_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(roll ,"scale" , Vector2(.9 , .9), .1)





func _on_roll_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(roll , "scale" , Vector2(1 , 1), .1)
	rolldie()
	currentroll += 1
	rollctext.text = str(currentroll)
	if currentroll > highroll:
		highroll = currentroll
		hstt.text = "-HIGH SCORE = " + str(highroll)
		emit_signal("highroll_changed")
		save_data()


func rolldie():
	var f = randi_range(1 , 6)
	f1.visible = false
	f2.visible = false
	f3.visible = false
	f4.visible = false
	f5.visible = false
	f6.visible = false
	if f == 1:
		f1.visible = true
		if mode == "NORMAL":
			if vramchoose > currentvram:
				var y = min(1 , vramchoose - currentvram)
				addvram(y * 1024)
				currentvram += y
				info.text = str(y) + " GB VRAM ADDED"
			elif ramchoose > currentram:
				var y = min(1 , ramchoose - currentram)
				addram(y * 1024)
				currentram += y
				info.text = str(y) + " GB RAM ADDED"
			elif cpuchoose > currentcpu:
				var y = min(1 , cpuchoose - currentcpu)
				addthread(y * 1)
				currentcpu += y
				info.text = str(y) + " CPU THREAD ADDED"
			elif currentram >= ramchoose and currentvram >= vramchoose and currentcpu >= cpuchoose:
				info.text = "ALL CAPS REACHED"
			elif currentcpu <= 0 and currentram <= 0 and currentvram <= 0:
				gameover()
		if mode == "HARD":
			if vramchoose > currentvram:
				var y = min(2 , vramchoose - currentvram)
				addvram(y * 1024)
				currentvram += y
				info.text = str(y) + " GB VRAM ADDED"
			elif ramchoose > currentram:
				var y = min(2 , ramchoose - currentram)
				addram(y * 1024)
				currentram += y
				info.text = str(y) + " GB RAM ADDED"
			elif cpuchoose > currentcpu:
				var y = min(2 , cpuchoose - currentcpu)
				addthread(y * 1)
				currentcpu += y
				info.text = str(y) + " CPU THREAD ADDED"
			elif currentram >= ramchoose and currentvram >= vramchoose and currentcpu >= cpuchoose:
				info.text = "ALL CAPS REACHED"
			elif currentcpu <= 0 and currentram <= 0 and currentvram <= 0:
				gameover()
		if mode == "NM":
			if vramchoose > currentvram:
				var y = min(3 , vramchoose - currentvram)
				addvram(y * 1024)
				currentvram += y
				info.text = str(y) + " GB VRAM ADDED"
			elif ramchoose > currentram:
				var y = min(3 , ramchoose - currentram)
				addram(y * 1024)
				currentram += y
				info.text = str(y) + " GB RAM ADDED"
			elif cpuchoose > currentcpu:
				var y = min(3 , cpuchoose - currentcpu)
				addthread(y * 1)
				currentcpu += y
				info.text = str(y) + " CPU THREAD ADDED"
			elif currentram >= ramchoose and currentvram >= vramchoose and currentcpu >= cpuchoose:
				info.text = "ALL CAPS REACHED"
			elif currentcpu <= 0 and currentram <= 0 and currentvram <= 0:
				gameover()
		if mode == "ET":
			if vramchoose > currentvram:
				var y = min(4 , vramchoose - currentvram)
				addvram(y * 1024)
				currentvram += y
				info.text = str(y) + " GB VRAM ADDED"
			elif ramchoose > currentram:
				var y = min(4 , ramchoose - currentram)
				addram(y * 1024)
				currentram += y
				info.text = str(y) + " GB RAM ADDED"
			elif cpuchoose > currentcpu:
				var y = min(4 , cpuchoose - currentcpu)
				addthread(y * 1)
				currentcpu += y
				info.text = str(y) + " CPU THREAD ADDED"
			elif currentram >= ramchoose and currentvram >= vramchoose and currentcpu >= cpuchoose:
				info.text = "ALL CAPS REACHED"
			elif currentcpu <= 0 and currentram <= 0 and currentvram <= 0:
				gameover()
	elif f == 2:
		f2.visible = true
		if mode == "NORMAL":
			if vramchoose > currentvram:
				var y = min(2 , vramchoose - currentvram)
				addvram(y * 1024)
				currentvram += y
				info.text = str(y) + " GB VRAM ADDED"
			elif ramchoose > currentram:
				var y = min(2 , ramchoose - currentram)
				addram(y * 1024)
				currentram += y
				info.text = str(y) + " GB RAM ADDED"
			elif cpuchoose > currentcpu:
				var y = min(2 , cpuchoose - currentcpu)
				addthread(y * 1)
				currentcpu += y
				info.text = str(y) + " CPU THREAD ADDED"
			elif currentram >= ramchoose and currentvram >= vramchoose and currentcpu >= cpuchoose:
				info.text = "ALL CAPS REACHED"
			elif currentcpu <= 0 and currentram <= 0 and currentvram <= 0:
				gameover()
		if mode == "HARD":
			if vramchoose > currentvram:
				var y = min(4 , vramchoose - currentvram)
				addvram(y * 1024)
				currentvram += y
				info.text = str(y) + " GB VRAM ADDED"
			elif ramchoose > currentram:
				var y = min(4 , ramchoose - currentram)
				addram(y * 1024)
				currentram += y
				info.text = str(y) + " GB RAM ADDED"
			elif cpuchoose > currentcpu:
				var y = min(4 , cpuchoose - currentcpu)
				addthread(y * 1)
				currentcpu += y
				info.text = str(y) + " CPU THREAD ADDED"
			elif currentram >= ramchoose and currentvram >= vramchoose and currentcpu >= cpuchoose:
				info.text = "ALL CAPS REACHED"
			elif currentcpu <= 0 and currentram <= 0 and currentvram <= 0:
				gameover()
		if mode == "NM":
			if vramchoose > currentvram:
				var y = min(5 , vramchoose - currentvram)
				addvram(y * 1024)
				currentvram += y
				info.text = str(y) + " GB VRAM ADDED"
			elif ramchoose > currentram:
				var y = min(5 , ramchoose - currentram)
				addram(y * 1024)
				currentram += y
				info.text = str(y) + " GB RAM ADDED"
			elif cpuchoose > currentcpu:
				var y = min(5 , cpuchoose - currentcpu)
				addthread(y * 1)
				currentcpu += y
				info.text = str(y) + " CPU THREAD ADDED"
			elif currentram >= ramchoose and currentvram >= vramchoose and currentcpu >= cpuchoose:
				info.text = "ALL CAPS REACHED"
			elif currentcpu <= 0 and currentram <= 0 and currentvram <= 0:
				gameover()
		if mode == "ET":
			if vramchoose > currentvram:
				var y = min(6 , vramchoose - currentvram)
				addvram(y * 1024)
				currentvram += y
				info.text = str(y) + " GB VRAM ADDED"
			elif ramchoose > currentram:
				var y = min(6 , ramchoose - currentram)
				addram(y * 1024)
				currentram += y
				info.text = str(y) + " GB RAM ADDED"
			elif cpuchoose > currentcpu:
				var y = min(6 , cpuchoose - currentcpu)
				addthread(y * 1)
				currentcpu += y
				info.text = str(y) + " CPU THREAD ADDED"
			elif currentram >= ramchoose and currentvram >= vramchoose and currentcpu >= cpuchoose:
				info.text = "ALL CAPS REACHED"
			elif currentcpu <= 0 and currentram <= 0 and currentvram <= 0:
				gameover()
	elif f == 3:
		f3.visible = true
		if mode == "NORMAL":
			if vramchoose > currentvram:
				var y = min(3 , vramchoose - currentvram)
				addvram(y * 1024)
				currentvram += y
				info.text = str(y) + " GB VRAM ADDED"
			elif ramchoose > currentram:
				var y = min(3 , ramchoose - currentram)
				addram(y * 1024)
				currentram += y
				info.text = str(y) + " GB RAM ADDED"
			elif cpuchoose > currentcpu:
				var y = min(3 , cpuchoose - currentcpu)
				addthread(y * 1)
				currentcpu += y
				info.text = str(y) + " CPU THREAD ADDED"
			elif currentram >= ramchoose and currentvram >= vramchoose and currentcpu >= cpuchoose:
				info.text = "ALL CAPS REACHED"
			elif currentcpu <= 0 and currentram <= 0 and currentvram <= 0:
				gameover()
		if mode == "HARD":
			if vramchoose > currentvram:
				var y = min(6 , vramchoose - currentvram)
				addvram(y * 1024)
				currentvram += y
				info.text = str(y) + " GB VRAM ADDED"
			elif ramchoose > currentram:
				var y = min(6 , ramchoose - currentram)
				addram(y * 1024)
				currentram += y
				info.text = str(y) + " GB RAM ADDED"
			elif cpuchoose > currentcpu:
				var y = min(6 , cpuchoose - currentcpu)
				addthread(y * 1)
				currentcpu += y
				info.text = str(y) + " CPU THREAD ADDED"
			elif currentram >= ramchoose and currentvram >= vramchoose and currentcpu >= cpuchoose:
				info.text = "ALL CAPS REACHED"
			elif currentcpu <= 0 and currentram <= 0 and currentvram <= 0:
				gameover()
		if mode == "NM":
			if vramchoose > currentvram:
				var y = min(7 , vramchoose - currentvram)
				addvram(y * 1024)
				currentvram += y
				info.text = str(y) + " GB VRAM ADDED"
			elif ramchoose > currentram:
				var y = min(7 , ramchoose - currentram)
				addram(y * 1024)
				currentram += y
				info.text = str(y) + " GB RAM ADDED"
			elif cpuchoose > currentcpu:
				var y = min(7 , cpuchoose - currentcpu)
				addthread(y * 1)
				currentcpu += y
				info.text = str(y) + " CPU THREAD ADDED"
			elif currentram >= ramchoose and currentvram >= vramchoose and currentcpu >= cpuchoose:
				info.text = "ALL CAPS REACHED"
			elif currentcpu <= 0 and currentram <= 0 and currentvram <= 0:
				gameover()
		if mode == "ET":
			if vramchoose > currentvram:
				var y = min(8 , vramchoose - currentvram)
				addvram(y * 1024)
				currentvram += y
				info.text = str(y) + " GB VRAM ADDED"
			elif ramchoose > currentram:
				var y = min(8 , ramchoose - currentram)
				addram(y * 1024)
				currentram += y
				info.text = str(y) + " GB RAM ADDED"
			elif cpuchoose > currentcpu:
				var y = min(8 , cpuchoose - currentcpu)
				addthread(y * 1)
				currentcpu += y
				info.text = str(y) + " CPU THREAD ADDED"
			elif currentram >= ramchoose and currentvram >= vramchoose and currentcpu >= cpuchoose:
				info.text = "ALL CAPS REACHED"
			elif currentcpu <= 0 and currentram <= 0 and currentvram <= 0:
				gameover()
	elif f == 4:
		f4.visible = true
		if mode == "NORMAL":
			if currentvram > 0:
				frvram(1024)
				info.text = "1 GB VRAM REMOVED"
			elif currentram > 0:
				frram(1024)
				info.text = "1 GB RAM REMOVED"
			elif currentcpu > 0:
				frthreads(1)
				info.text = "1 CPU THREAD REMOVED"
		if mode == "HARD":
			if currentvram > 0:
				frvram(2048)
				info.text = "2 GB VRAM REMOVED"
			elif currentram > 0:
				frram(2048)
				info.text = "2 GB RAM REMOVED"
			elif currentcpu > 0:
				frthreads(2)
				info.text = "2 CPU THREAD REMOVED"
		if mode == "NM":
			if currentvram > 0:
				frvram(3072)
				info.text = "3 GB VRAM REMOVED"
			elif currentram > 0:
				frram(3072)
				info.text = "3 GB RAM REMOVED"
			elif currentcpu > 0:
				frthreads(3)
				info.text = "3 CPU THREAD REMOVED"
		if mode == "ET":
			if currentvram > 0:
				frvram(4096)
				info.text = "4 GB VRAM REMOVED"
			elif currentram > 0:
				frram(4096)
				info.text = "4 GB RAM REMOVED"
			elif currentcpu > 0:
				frthreads(4)
				info.text = "4 CPU THREAD REMOVED"
	elif f == 5:
		f5.visible = true
		if mode == "NORMAL":
			if currentvram > 0:
				frvram(2048)
				info.text = "2 GB VRAM REMOVED"
			elif currentram > 0:
				frram(2048)
				info.text = "2 GB RAM REMOVED"
			elif currentcpu > 0:
				frthreads(2)
				info.text = "2 CPU THREAD REMOVED"
		if mode == "HARD":
			if currentvram > 0:
				frvram(4096)
				info.text = "4 GB VRAM REMOVED"
			elif currentram > 0:
				frram(4096)
				info.text = "4 GB RAM REMOVED"
			elif currentcpu > 0:
				frthreads(4)
				info.text = "4 CPU THREAD REMOVED"
		if mode == "NM":
			if currentvram > 0:
				frvram(5120)
				info.text = "5 GB VRAM REMOVED"
			elif currentram > 0:
				frram(5120)
				info.text = "5 GB RAM REMOVED"
			elif currentcpu > 0:
				frthreads(5)
				info.text = "5 CPU THREAD REMOVED"
		if mode == "ET":
			if currentvram > 0:
				frvram(6144)
				info.text = "6 GB VRAM REMOVED"
			elif currentram > 0:
				frram(6144)
				info.text = "6 GB RAM REMOVED"
			elif currentcpu > 0:
				frthreads(6)
				info.text = "6 CPU THREAD REMOVED"
	elif f == 6:
		f6.visible = true
		info.text = "SAFE"
	indicatorupd()


func hmainui():
	cpui.visible = false
	rami.visible = false
	vrami.visible = false
	f1.visible = false
	f2.visible = false
	f3.visible = false
	f4.visible = false
	f5.visible = false
	f6.visible = false
	roll.visible = false
	rollctext.visible = false
	hstt.visible = false
	g1.visible = false
	g2.visible = false
	g3.visible = false
	y1.visible = false
	y2.visible = false
	y3.visible = false
	r1.visible = false
	r2.visible = false
	r3.visible = false
	info.visible = false


func smainui():
	roll.visible = true
	rollctext.visible = true
	hstt.visible = true
	cpui.visible = true
	vrami.visible = true
	rami.visible = true
	info.visible = true

func gameover():
	hmainui()
	gback.visible = true



func frram(ramf :int):
	@warning_ignore("integer_division")
	var ramfg = ramf / 1024
	for l in range(ramfg):
		if ramunit.size() > 0:
			ramunit.pop_back()
			currentram = max(0 , currentram - 1)


func frvram(vramf :int):
	@warning_ignore("integer_division")
	var vramfg = vramf / 16
	for g in range(vramfg):
		if vramunit.size() > 0:
			vramunit.pop_back()
	@warning_ignore("integer_division")
	currentvram = max(0 , currentvram - (vramf / 1024))


func frthreads(threadsf :int):
	sthread = true
	for t in range(threadsf):
		if threadunit.size() > 0:
			var j: Thread = threadunit.pop_back()
			j.wait_to_finish()
			currentcpu = max(0 , currentcpu - 1)
	sthread = false


func _on_checker_1_second_timeout():
	indicatorupd()
	if currentroll >= 15 and stag1 == false:
		animat.play("Stage 1")
		stag1 = true
	if currentroll >= 45 and stag2 == false:
		animat.play("Stage 2")
		stag2 = true
	if currentroll >= 100 and stag3 == false:
		animat.play("Stage 3")
		stag3 = true


func indicatorupd():
	g1.visible = false
	g2.visible = false
	g3.visible = false
	y1.visible = false
	y2.visible = false
	y3.visible = false
	r1.visible = false
	r2.visible = false
	r3.visible = false
	if ramchoose > 0:
		var xz = float(currentram) / float(ramchoose)
		if xz >= 0.7:
			r2.visible = true
		elif xz >= 0.4:
			y2.visible = true
		else:
			g2.visible = true
	else:
		g2.visible = true
	
	if vramchoose > 0:
		var xo = float(currentvram) / float(vramchoose)
		if xo >= 0.7:
			r3.visible = true
		elif xo >= 0.4:
			y3.visible = true
		else:
			g3.visible = true
	else:
		g3.visible = true
	
	
	if cpuchoose > 0:
		var xt = float(currentcpu) / float(cpuchoose)
		if xt >= 0.7:
			r1.visible = true
		elif xt >= 0.4:
			y1.visible = true
		else:
			g1.visible = true
	else:
		g1.visible = true






func _on_stats_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(stats , "scale" , Vector2(.9 ,.9), .1)





func _on_stats_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(stats , "scale" , Vector2(1 , 1), .1)
	hmainui()
	statui.visible = true
	$"Canvas/Stats UI/Content".text = cpuname + "\n" + gpuname



var cpuname = OS.get_processor_name()
var gpuname = RenderingServer.get_video_adapter_name()




func _on_close_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(closrst , "scale" , Vector2(.9 ,.9) ,.1)




func _on_close_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(closrst , "scale" , Vector2(1 ,1) ,.1)
	statui.visible = false
	smainui()




func _on_normal_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(n , "scale" , Vector2(.9 , .9), .1)





func _on_normal_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(n , "scale" , Vector2(1 , 1), .1)
	mode = "NORMAL"
	df.visible = false





func _on_hard_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(h , "scale" , Vector2(.9, .9), .1)





func _on_hard_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(h , "scale" , Vector2(1 , 1), .1)
	mode = "HARD"
	df.visible = false





func _on_nm_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(nm , "scale" , Vector2(.9 ,.9),.1)




func _on_nm_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(nm , "scale" , Vector2(1 , 1), .1)
	mode = "NM"
	df.visible = false





func _on_et_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(et , "scale" , Vector2(.9 ,.9), .1)





func _on_et_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(et , "scale" , Vector2(1 , 1), .1)
	mode = "ET"
	df.visible = false




func _on_te_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(ftg , "scale" , Vector2(.9 ,.9), .1)





func _on_te_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(ftg , "scale" , Vector2(1 , 1), .1)
	get_tree().change_scene_to_file("res://scenes/free test.tscn")




func _on_int_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(inst , "scale" , Vector2(.9 ,.9), .1)




func _on_int_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(inst , "scale" , Vector2(1 ,1), .1)
	get_tree().change_scene_to_file("res://scenes/instructions.tscn")
