extends Node2D




@onready var roll:TextureButton = $Canvas/Roll
@onready var animat:AnimationPlayer = $"Canvas/Background/Background Animation"
@onready var f1:Sprite2D = $"Canvas/1"
@onready var f2:Sprite2D = $"Canvas/2"
@onready var f3:Sprite2D = $"Canvas/3"
@onready var f4:Sprite2D = $"Canvas/4"
@onready var f5:Sprite2D = $"Canvas/5"
@onready var f6:Sprite2D = $"Canvas/6"
@onready var rollctext:RichTextLabel = $"Canvas/Roll Counter"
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








func _ready():
	info.text = ""
	stats.pivot_offset = stats.size / 2
	roll.pivot_offset = roll.size / 2
	closrst.pivot_offset = closrst.size / 2






func _on_roll_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(roll ,"scale" , Vector2(.9 , .9), .1)





func _on_roll_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(roll , "scale" , Vector2(1 , 1), .1)
	rolldie()
	currentroll += 1
	rollctext.text = str(currentroll)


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
	elif f == 2:
		f2.visible = true
	elif f == 3:
		f3.visible = true
	elif f == 4:
		f4.visible = true
	elif f == 5:
		f5.visible = true
	elif f == 6:
		f6.visible = true








func _on_stats_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(stats , "scale" , Vector2(.9 ,.9), .1)





func _on_stats_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(stats , "scale" , Vector2(1 , 1), .1)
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
