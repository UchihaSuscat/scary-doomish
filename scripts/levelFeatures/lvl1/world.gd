extends Node3D

@onready var lever_off_sprite = $"lever(off)"
@onready var lever_off_area = $Lever_off_interactable_area

@onready var lever_on_sprite = $"lever(on)"

var player_in_area = false
var level_complete = false

func _on_lever_off_interactable_area_body_entered(body):
	if body.is_in_group("player"):
		player_in_area = true

func _on_lever_off_interactable_area_body_exited(body):
	if body.is_in_group("player"):
		player_in_area = false

func _process(delta):
	if player_in_area and Input.is_action_just_pressed("INTERACT"):
		lever_on_sprite.show()
		$UI/UWIN.show()
		lever_off_area.queue_free()
		lever_off_sprite.queue_free()
		level_complete = true


func _on_level_complete_body_entered(body):
	if body.is_in_group("player") and level_complete:
		get_tree().change_scene_to_file("res://scenes/next_lvl.tscn")


func _on_objective_timer_timeout():
	$UI/Objective.hide()
