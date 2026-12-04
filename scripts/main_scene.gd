extends Node2D

var ramunit:Array[PackedByteArray] = []
var vramunit: Array[ImageTexture] = []
var threadunit := []
var cccram = OS.get_memory_info()
var cccpu = OS.get_processor_count()



#ram
func addram(cram: int):
	var ramunitc := PackedByteArray()
	ramunitc.resize(cram * 1024 * 1024)
	ramunitc.fill(1)
	ramunit.append(ramunitc)


#vram
func addvram(vram: int):
	var vramunitc := int(sqrt(vram * 262144))
	var imgload := Image.create(vramunitc , vramunitc , false , Image.FORMAT_RGBA8)
	imgload.fill(Color.WHITE)
	var load2 := ImageTexture.create_from_image(imgload)
	vramunit.append(load2)



#cpu threads
func addthread(threads: int):
	for x in threads:
		var y = Thread.new()
		y.start(equ)
		threadunit.append(y)

func equ():
	var t :float = 1
	while true:
		t = sin(t) * cos(t) + 1
