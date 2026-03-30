extends Control

var world: PackedScene = preload("res://scenes/world.tscn")

@onready var player : CharacterBody3D = get_tree().get_first_node_in_group("player")

@onready var play_button = $PlayButton
@onready var settings = $Settings
@onready var controls = $Controls
@onready var quit_button = $QuitButton

@onready var sens_input = $"Settings page/LineEdit"

func _input(event):
	if Input.is_action_just_pressed("QUIT"):
		get_tree().quit()

func _on_play_button_pressed():
	get_tree().change_scene_to_packed(world)

func _on_quit_button_pressed():
	get_tree().quit()

func _on_settings_pressed():
	play_button.hide()
	settings.hide()
	controls.hide()
	quit_button.hide()
	$"Settings page".show()
	


func _on_back_pressed():
	play_button.show()
	settings.show()
	controls.show()
	quit_button.show()
	$"Settings page".hide()
