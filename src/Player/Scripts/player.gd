extends Node3D

var CRANK = 1

#movement
var canmove = true
var speed = 0.1

var focus = false

var x_dir = 0
var z_dir = 0

# make sure to also change this in the player script
# if this ever needs to be changed
var camera_height = 17.822
var camera_width = (camera_height/9) * 16

var border_width = (camera_width - camera_height)/2 
var x_min = border_width - (camera_width/2)
var x_max = (camera_width/2) - border_width

var z_min = -(camera_height/2)
var z_max = (camera_height/2)

var Shooting = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Left"):
		x_dir += -1
	if event.is_action_released("Left"):
		x_dir += 1
	if event.is_action_pressed("Right"):
		x_dir += 1
	if event.is_action_released("Right"):
		x_dir += -1
	if event.is_action_pressed("Up"):
		z_dir += -1
	if event.is_action_released("Up"):
		z_dir += 1
	if event.is_action_pressed("Down"):
		z_dir += 1
	if event.is_action_released("Down"):
		z_dir += -1
	
	#focus
	if event.is_action_pressed("focus"):
		focus = true
	if event.is_action_released("focus"):
		focus = false
	
	#shoot
	if event.is_action_pressed("Shoot"):
		Shooting = true
	if event.is_action_released("Shoot"):
		Shooting = false
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var x_to = 0
	var z_to = 0
	
	
	
	if canmove:
		var stupiddumbvector = Vector2(x_dir, z_dir)
		#normalize movement
		if (x_dir != 0 && z_dir != 0):
			stupiddumbvector.normalized()
		
		x_to = speed * stupiddumbvector.x
		z_to = speed * stupiddumbvector.y
		
		
	if Shooting == true:
		#bullet spawn code here
		if CRANK == 1:
			#bullet code for this level here
			pass
		pass
	
	if focus == true:
		x_to /= 2
		z_to /= 2
	
	#actually move
	position.x += x_to
	position.z += z_to
	
	#force player to stay in field
	position.z = clamp(position.z, z_min, z_max)
	position.x = clamp(position.x, x_min, x_max)
	

#positions reset
func _on_hurt_box_hit(newHealth: int) -> void:
	if newHealth >= 0:
		position = Vector3(0, 0, 6.5)
