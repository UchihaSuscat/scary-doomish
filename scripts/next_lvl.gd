extends Control

var lvl2: PackedScene = preload("res://scenes/lvl_2.tscn")

func _input(event):
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	if Input.is_action_just_pressed("QUIT"):
		get_tree().quit()

func _on_next_lvl_pressed():
	get_tree().change_scene_to_packed(lvl2)


func _on_quit_pressed():
	get_tree().quit()
