extends CharacterBody3D

@onready var sprite = $AnimatedSprite3D
@onready var vision_raycast = $VisionRaycast

@export var move_speed = 2.0
@export var attack_range = 2.0

@onready var player : CharacterBody3D = get_tree().get_first_node_in_group("player")

var dead = false
var spoted: bool = false

func _physics_process(delta):
	if dead:
		return

	if spoted:
		var dir = player.global_position - global_position
		dir.y = 0.0
		dir = dir.normalized()
		velocity = dir * move_speed
		sprite.play("Attack")
		attempt_to_kill_player()
	else:
		velocity.x = 0
		velocity.z = 0
		sprite.play("Idle")  

	move_and_slide()

func attempt_to_kill_player():
	var dist_to_player = global_position.distance_to(player.global_position)
	if dist_to_player > attack_range:
		return
	
	var eye_line = Vector3.UP * 1.5
	var query = PhysicsRayQueryParameters3D.create(global_position + eye_line, player.global_position + eye_line, 1)
	var result = get_world_3d().direct_space_state.intersect_ray(query)
	if result.is_empty():
		player.kill()

func kill():
	dead = true
	$DeathSound.play()
	sprite.play("Death")
	$Death.start()
	$CollisionShape3D.disabled = true

func _on_visiontimer_timeout():
	#spoted = false
	
	var player_position = player.global_position
	vision_raycast.look_at(player_position, Vector3.UP)
	vision_raycast.force_raycast_update()
	
	if vision_raycast.is_colliding():
		var collider = vision_raycast.get_collider()
		if collider and collider.is_in_group("player"):
			spoted = true
		else:
			spoted = false
	else:
		spoted = false
	
"""
	var overlap = $VisionArea.get_overlapping_bodies()
	if overlap.size() > 0:
		for colliding_body in overlap:
			if colliding_body.name == "Player":
				var player_position = colliding_body.global_position
				vision_raycast.look_at(player_position, Vector3.UP)
				vision_raycast.force_raycast_update()
				
				if vision_raycast.is_colliding():
					var collider = vision_raycast.get_collider()
					if collider.name == "Player":
						spoted = true
						break
"""


func _on_death_timeout():
	queue_free()
