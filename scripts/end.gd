extends Control

func _input(event):
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_end_pressed():
	get_tree().quit()


func _on_replay_pressed():
	get_tree().change_scene_to_file("res://scenes/world.tscn")
