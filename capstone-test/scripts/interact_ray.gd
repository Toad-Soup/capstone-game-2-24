extends RayCast3D

@onready var prompt = $Prompt
@onready var player = $"../.."

var curr_collider = null
var can_interact = false;

func _ready() -> void:
	prompt.text = ""

func _physics_process(_delta):
	var collider = get_collider()	#get the colliders info
	
	if ($".".is_colliding()):
		curr_collider = collider
		if collider is Interactable and StaticBody3D:	#check to enssure its colliding with the correct thing
			prompt.text = collider.prompt_message	#change prompt
			
			if collider.name == "Monitor":
				can_interact = true			
			
			var mesh = collider.get_node("Child") as MeshInstance3D	#get the child node to alter shader
			if mesh and mesh.has_method("enable_shader"):	#check to make sure it has the func
					mesh.enable_shader()	#change the shader
					
	if not is_colliding():
		prompt.text = ""
		if curr_collider != null:
			var mesh = curr_collider.get_node_or_null("Child") as MeshInstance3D
			if mesh and mesh.has_method("disable_shader"):
					mesh.disable_shader();
					
func _input(event)->void:
	#before switching scenes, get the players current position and the current scene to go back to
	SceneSwitcher.previous_scene_path = get_tree().current_scene.scene_file_path
	SceneSwitcher.player_spawn_position = player.global_position
	if event.is_action_pressed("ui_interact") and can_interact == true:
		SceneSwitcher.start_tween = true
		await get_tree().create_timer(.8).timeout
		get_tree().change_scene_to_file("res://scenes/computer_screen.tscn")
