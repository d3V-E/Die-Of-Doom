extends Node2D

@onready var animator:AnimationPlayer = $CanvasLayer/Background/AnimationPlayer


func _ready():
	animator.play("Starter")
