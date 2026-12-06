extends Node2D

@onready var animator:AnimationPlayer = $CanvasLayer/Background/AnimationPlayer


func _ready():
	animator.play("Starter")


func _on_timer_timeout():
	get_tree().change_scene_to_file("res://scenes/disclaimer.tscn")
