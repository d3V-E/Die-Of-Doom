extends Node2D




func _on_redirect_timeout():
	get_tree().change_scene_to_file("res://scenes/main_scene.tscn")
