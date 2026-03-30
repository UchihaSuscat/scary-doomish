extends CharacterBody3D

@onready var sprite = $CanvasLayer/GunBase/AnimatedSprite2D
@onready var raycast = $RayCast3D
@onready var shoot_sound = $ShootSound

const SPEED = 15.0
var mouse_sens = 0.1
const controller_sens = 2.0
const movement_sens = 5.0

var can_shoot = true
var dead = false

var right_stick = Vector2.ZERO

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	$CanvasLayer/DeathScreen/Panel/Button.button_up.connect(restart)

	sprite.animation_finished.connect(shoot_anim_done)

func _input(event):
	if dead:
		return
	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x * mouse_sens

func _process(delta):
	if Input.is_action_just_pressed("QUIT"):
		get_tree().quit()
	if Input.is_action_just_pressed("RESTART"):
		restart()
	
	if dead:
		return
	
	if Input.is_action_just_pressed("SHOOT"):
		shoot()


func _physics_process(delta):
	if dead:
		return
	
	var input_dir = Input.get_vector("LEFT", "RIGHT", "UP", "DOWN")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func restart():
	get_tree().reload_current_scene()

func shoot():
	if !can_shoot:
		return
	
	can_shoot = false
	
	sprite.play("Shoot")
	shoot_sound.play()
	
	if raycast.is_colliding() and raycast.get_collider().has_method("kill"):
		raycast.get_collider().kill()

func shoot_anim_done():
	can_shoot = true

func kill():
	dead = true
	$CanvasLayer/DeathScreen.show()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
