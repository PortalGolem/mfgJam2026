class_name Player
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
var barrel_timer = 0.0
var barrelRotation = 0.0
var barrel_rotation_tick = 15.0
var barrel_Rotation_max = 45.0
var bullet_speed = 65.0
var bullet_width:float = 0.7
var dia_bullet_timer = 3
var big_bullet_timer = 8
var setUpTerminal := false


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

var Shoot_Sound := preload("res://assets/Music/BulletShoot.mp3")
var CrankReady_Sound := preload("res://assets/Music/CrankReady.mp3")

var Shooting = false
var bullet:PackedScene = preload("res://src/Objects/Bullets/PlayerBullet.tscn")
var dia_bullet:PackedScene = preload("res://src/Objects/Bullets/player_bullet_diamond.tscn")
@onready var terminal:Terminal = $"../../GUI/HUD/Panel/Left/VBoxContainer/MarginContainer/Terminal"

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
		var barrel_time = 0.1
		barrel_timer += delta
		if barrel_timer >= barrel_time:
			if x_dir == 0:
				if barrelRotation != 0:
					barrelRotation = move_toward(barrelRotation, 0, barrel_rotation_tick)
			if x_dir == -1:
				barrelRotation = move_toward(barrelRotation, -barrel_Rotation_max, barrel_rotation_tick)
			if x_dir == 1:
				barrelRotation = move_toward(barrelRotation, barrel_Rotation_max, barrel_rotation_tick)
			barrel_timer = 0.0
		self.rotation.z = deg_to_rad(barrelRotation)
		
	##setting CRANK level##
	if blood_meter >= blood_tick && terminaled:
		CRANK += 1
		terminaled = false
		blood_meter = 0
		$HurtBox.invincibilityTimer = 0
		
	
	##make sure you dont over-crank
	if CRANK_ELEVEN:
		CRANK = 11
	else:
		CRANK = clamp(CRANK, 0, CRANK_MAX)
		
	##SHOOTING##
	bulletTimer += delta
	if Shooting == true and canmove:
		AudioUtil.play_sound(Shoot_Sound)
		if CRANK == 11:
			if bulletTimer > defaultFireRate/7:
				bulletTimer = 0
				for i in 15:
					var newBullet:Bullet = bullet.instantiate()
					newBullet.direction = Vector3(0, 0, -1) * basis
					newBullet.position = bullet_line(position, 15, bullet_width-0.5, i) + newBullet.direction
					newBullet.speed = bullet_speed
					get_parent_node_3d().add_child(newBullet)
			
		else:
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
							newBullet.position = position + newBullet.direction
							newBullet.speed = bullet_speed/2
							newBullet.scale_object_local(Vector3(2, 1, 2))
							big_bullet_timer = big_bullet_time
							get_parent_node_3d().add_child(newBullet)
						else:
							big_bullet_timer -= 1
					if CRANK >= 7:
						var big_bullet_speed = 35
						if big_bullet_timer == 2:
							var newBullet:Bullet = bullet.instantiate()
							newBullet.direction = Vector3(0, 0, -1) * basis
							newBullet.position = position + newBullet.direction
							newBullet.speed = bullet_speed/2
							newBullet.scale_object_local(Vector3(2, 1, 2))
							get_parent_node_3d().add_child(newBullet)
							
						if CRANK >= 8:
							var dia_bullet_speed = 20
							var dia_bullet_time = 1
							var dia_bullets = CRANK - 7
							if CRANK == 10:
								dia_bullets = 5
							if dia_bullet_timer == 0:
								for i in dia_bullets:
									var newBullet:Bullet = dia_bullet.instantiate()
									newBullet.direction = Vector3(0, 0, -1) * basis
									newBullet.position = bullet_line(position, dia_bullets, bullet_width, i) + newBullet.direction
									newBullet.speed = dia_bullet_speed
									dia_bullet_timer = dia_bullet_time
									get_parent_node_3d().add_child(newBullet)
							else:
								dia_bullet_timer -= 1
						
	
	if focus == true:
		x_to /= 2
		z_to /= 2
		$HitboxMarkerCoordinates/HITBOX_MARKER.visible = true
	else:
		$HitboxMarkerCoordinates/HITBOX_MARKER.visible = false
	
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
	return Vector3(position.x - (((number_of_bullets-1) * width_of_bullet)/2) + (i * width_of_bullet), position.y, position.z)


func _on_hurt_box_hit_power_block() -> void:
	blood_meter += 1
	if blood_meter > blood_tick and not setUpTerminal:
		setUpTerminal = true
		AudioUtil.play_sound(CrankReady_Sound)
		terminal._blood_ready()

func _on_terminal_finish_level_up() -> void:
	terminaled = true
	setUpTerminal = false

##SCOREBLOCKSCROE##
func _on_hurt_box_hit_score_block() -> void:
	var scoreblock_score = 100
	ScoreMan.add_score(scoreblock_score)
	pass # Replace with function body.
