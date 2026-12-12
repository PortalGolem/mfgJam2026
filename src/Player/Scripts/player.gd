extends Node3D

var CRANK = 1
var CRANK_MAX = 10
var CRANK_ELEVEN = false

@export var blood_meter = 0
var blood_tick = 10
var terminaled = false


#movement
var canmove = true
@export var speed = 0.2
@export var defaultFireRate = .07
var barrelRotation = 30
var bullet_speed = 65
var bullet_width:float = 0.7
var big_bullet_timer = 8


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
var bulletTimer:float = 0

var Shooting = false
@onready var bullet:PackedScene = preload("res://src/Objects/Bullets/PlayerBullet.tscn")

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
		##MOVEMENT##
		var stupiddumbvector = Vector2(x_dir, z_dir)
		#normalize movement
		if (x_dir != 0 && z_dir != 0):
			stupiddumbvector.normalized()
		
		x_to = speed * stupiddumbvector.x
		z_to = speed * stupiddumbvector.y
		
		##rotation##
		if x_dir == -1:
			rotation.z = -barrelRotation
		if x_dir == 1:
			rotation.z = barrelRotation
		if x_dir == 0:
			rotation.z = 0
		
		bulletTimer += delta
		
	##setting CRANK level##
	if blood_meter >= blood_tick && terminaled:
		CRANK += 1
		terminaled = false
		blood_meter = 0
	
	##make sure you dont over-crank
	if CRANK_ELEVEN:
		CRANK = 11
	else:
		CRANK = clamp(CRANK, 0, CRANK_MAX)
	
	##SHOOTING##
	if Shooting == true:
		if CRANK <= 4:
			if bulletTimer > defaultFireRate:
				bulletTimer = 0
				for i in CRANK:
					var newBullet:Bullet = bullet.instantiate()
					newBullet.direction = Vector3(0, 0, -1) * basis
					newBullet.position = bullet_line(position, CRANK, bullet_width, i) + newBullet.direction
					newBullet.speed = bullet_speed
					get_parent_node_3d().add_child(newBullet)
		
		if CRANK >= 5:
			if bulletTimer > defaultFireRate:
				bulletTimer = 0
				for i in 3:
					var newBullet:Bullet = bullet.instantiate()
					newBullet.direction = Vector3(0, 0, -1) * basis
					newBullet.position = bullet_line(position, 3, bullet_width, i) + newBullet.direction
					newBullet.speed = bullet_speed
					
					get_parent_node_3d().add_child(newBullet)
				#PLACE OUTSIDE SPREAD BULLETS
				for i in 2:
					var spread = -0.05
					var number = 0
					if i == 1:
						spread *= -1
						number = 4
					
					var newBullet:Bullet = bullet.instantiate()
					newBullet.direction = Vector3(spread, 0, -1) * basis
					newBullet.position = bullet_line(position, 5, bullet_width, number) + newBullet.direction
					newBullet.speed = bullet_speed
					
					get_parent_node_3d().add_child(newBullet)
				
				#C6
				if CRANK >= 6:
					#BEEG BULET
					var big_bullet_speed = 35
					var big_bullet_time = 4
					if big_bullet_timer == 0:
						var newBullet:Bullet = bullet.instantiate()
						newBullet.direction = Vector3(0, 0, -1) * basis
						newBullet.position = bullet_line(position, 2, bullet_width, i) + newBullet.direction
						newBullet.speed = bullet_speed
						
						get_parent_node_3d().add_child(newBullet)
			if CRANK == 3:
				if bulletTimer > defaultFireRate:
					bulletTimer = 0
					for i in 3:
						var newBullet:Bullet = bullet.instantiate()
						newBullet.direction = Vector3(0, 0, -1) * basis
						newBullet.position = bullet_line(position, 3, bullet_width, i) + newBullet.direction
						newBullet.speed = bullet_speed
						
						get_parent_node_3d().add_child(newBullet)
			if CRANK == 4:
				if bulletTimer > defaultFireRate:
					bulletTimer = 0
					for i in 4:
						var newBullet:Bullet = bullet.instantiate()
						newBullet.direction = Vector3(0, 0, -1) * basis
						newBullet.position = bullet_line(position, 4, bullet_width, i) + newBullet.direction
						newBullet.speed = bullet_speed
						
						get_parent_node_3d().add_child(newBullet)
			if CRANK >= 5:
				if bulletTimer > defaultFireRate:
					bulletTimer = 0
					for i in 3:
						var newBullet:Bullet = bullet.instantiate()
						newBullet.direction = Vector3(0, 0, -1) * basis
						newBullet.position = bullet_line(position, 3, bullet_width, i) + newBullet.direction
						newBullet.speed = bullet_speed
						
						get_parent_node_3d().add_child(newBullet)
					#PLACE OUTSIDE SPREAD BULLETS
					for i in 2:
						var spread = -0.05
						var number = 0
						if i == 1:
							spread *= -1
							number = 4
						
						var newBullet:Bullet = bullet.instantiate()
						newBullet.direction = Vector3(spread, 0, -1) * basis
						newBullet.position = bullet_line(position, 5, bullet_width, number) + newBullet.direction
						newBullet.speed = bullet_speed
						
						get_parent_node_3d().add_child(newBullet)
					
					#C6
					if CRANK >= 6:
						#BEEG BULET
						var big_bullet_speed = 35
						var big_bullet_time = 4
						if big_bullet_timer == 0:
							var newBullet:Bullet = bullet.instantiate()
							newBullet.direction = Vector3(0, 0, -1) * basis
							newBullet.position = position + newBullet.direction
							newBullet.speed = bullet_speed/2
							newBullet.scale_object_local(Vector3(2, 1, 2))
							big_bullet_timer = big_bullet_time
							get_parent_node_3d().add_child(newBullet)
							print("SHOOT")
						else:
							big_bullet_timer -= 1
					
				
		pass
	
	if focus == true:
		x_to /= 2
		z_to /= 2
		$HITBOX_MARKER.visible = true
	else:
		$HITBOX_MARKER.visible = false
	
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
		
func bullet_line(position, number_of_bullets, width_of_bullet , i):
			return Vector3(position.x - (((number_of_bullets-1) * bullet_width)/2) + (i * bullet_width), position.y, position.z)
