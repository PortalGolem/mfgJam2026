extends Bullet

# make sure to also change this in the player script
# if this ever needs to be changed
var camera_height = 17.822
var camera_width = (camera_height/9) * 16

var border_width = (camera_width - camera_height)/2 
var x_min = border_width - (camera_width/2)
var x_max = (camera_width/2) - border_width

var z_min = -(camera_height/2)
var z_max = (camera_height/2)

var velocity:Vector3

func direction_changed():
	velocity = direction.normalized() * speed
	rotation.y = atan(velocity.x/velocity.z)

func speed_changed():
	velocity = direction.normalized() * speed
	rotation.y = atan(velocity.x/velocity.z)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if global_position.x < x_min:
		velocity.x = abs(velocity.x)
		rotation.y = atan(velocity.x/velocity.z)
	elif global_position.x > x_max:
		velocity.x = -abs(velocity.x)
		rotation.y = atan(velocity.x/velocity.z)
	if global_position.z > z_max:
		velocity.z = -abs(velocity.z)
		rotation.y = atan(velocity.x/velocity.z)
	elif global_position.z < z_min:
		velocity.z = abs(velocity.z)
		rotation.y = atan(velocity.x/velocity.z)
		
	global_position += velocity * delta
