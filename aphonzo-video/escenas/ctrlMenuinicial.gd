extends Node2D


func _onExit() -> void:
	get_tree().quit()


func _onPlay() -> void:
	get_tree().change_scene_to_file("res://escenas/Level1.tscn")
	
