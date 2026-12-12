extends Bullet

var bounceSound = preload("res://assets/Boing.mp3")

##two gets added for the two redundant bounces at the creation of a bullet
var bounces_max = 3 + 2
var bounces = 0
var prev_x_velocity = 0
var prev_z_velocity = 0

var velocity:Vector3

func direction_changed():
	velocity = direction.normalized() * speed
	rotation.y = atan(velocity.x/velocity.z)

func speed_changed():
	velocity = direction.normalized() * speed
	prev_x_velocity = velocity.x
	prev_z_velocity = velocity.y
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
	##check for bounces##
	if sign(prev_x_velocity) != sign(velocity.x):
		bounces += 1
		prev_x_velocity = velocity.x
		AudioUtil.play_sound(bounceSound)
	if sign(prev_z_velocity) != sign(velocity.z):
		bounces += 1
		prev_z_velocity = velocity.z
		AudioUtil.play_sound(bounceSound)
	
	global_position += velocity * delta
	
	if bounces > bounces_max:
		self.queue_free()
