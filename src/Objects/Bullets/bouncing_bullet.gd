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
var currentSpeed:float = 0

var velocity:Vector3

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if (currentSpeed != speed):
		velocity = direction.normalized() * speed
		print("speed changed! velocity is: ", velocity.x)
		currentSpeed = speed
	if global_position.x < x_min:
		print(x_min)
		print(global_position.x)
		velocity.x = abs(velocity.x)
		print("velocity is: ", velocity.x)
	if global_position.x > x_max:
		print(x_max)
		print(global_position.x)
		velocity.x = -abs(velocity.x)
		print("velocity is: ", velocity.x)
	if global_position.z > z_max:
		velocity.z = -abs(velocity.z)
	if global_position.z < z_min:
		velocity.z = abs(velocity.z)
	
	global_position += velocity * delta
