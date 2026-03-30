extends Node3D

@onready var enemy = $Enemy

func _process(delta):
	if enemy.dead == true:
		get_tree().change_scene_to_file("res://scenes/end.tscn")
