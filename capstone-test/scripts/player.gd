class_name Player
extends CharacterBody3D

@onready var head = $head
@onready var camera = $head/Camera3D

const MAX_SPEED: float= 50.0
const MOUSE_SENS: float = 0.4
const ACCEL: float = 5
const DEACCEL: float = 55;
var cur_speed: float = 0;

var current_speed = 2

func _ready() -> void:
	# Move mouse to center of the current viewport
	global_position = SceneSwitcher.player_spawn_position
	var center = get_viewport().size / 2
	Input.warp_mouse(center)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	if SceneSwitcher.play_anim:
		#play animation
		#print("playing tween")
		set_physics_process(false)
		var tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR).set_parallel(true)
		var target_position = self.global_position + Vector3(0.55, 0.43, 0.2)
		tween.set_trans(Tween.TRANS_CUBIC)
		tween.tween_property(self, "position", target_position, .6)
		tween.chain().tween_property(self, "position", target_position + Vector3(0, 0, 0.4), .2)
		await tween.finished
		tween.kill()
		enable_move()
		#set_physics_process(true)
	
func _input(event) -> void:
	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x * MOUSE_SENS
		#handle vertical looking?
		head.rotation_degrees.x -= event.relative.y * MOUSE_SENS
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-89), deg_to_rad(89))
		
	#check if esc kep is pressed
	if event.is_action_pressed("ui_cancel"):
		#make mouse visible
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
func _physics_process(delta):
	#add the gravity
	#print(global_position)
	if SceneSwitcher.start_tween:
		camera_transition(self,.3)
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	var input_direction: Vector2 = Input.get_vector("ui_a", "ui_d", "ui_w", "ui_s")
	var move_direction: Vector3 = (transform.basis * Vector3(input_direction.x, 0, input_direction.y)).normalized()
	
	if move_direction:
		#then move
		velocity.x = current_speed * move_direction.x
		velocity.z = current_speed * move_direction.z
	else:
		#otherwise stop
		#instead of just setting curernt speed to zero we can use DEACCEL to come to a gradual stop
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)
		
	move_and_slide()
	
func camera_transition(node, duration: float) -> void:
	#print("starting tween")
	set_physics_process(false)
	var tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR).set_parallel(true)
	var target_position = self.global_position + Vector3(-0.55, -0.43, -0.2)
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(node, "position", target_position, .6)
	tween.chain().tween_property(node, "position", target_position + Vector3(0, 0, -0.4), .2)
	await tween.finished
	tween.kill()


func enable_move() ->void:
	print("moving player")
	set_physics_process(true)
