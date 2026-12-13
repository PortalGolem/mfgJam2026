class_name Bullet
extends Node3D

@export var leave_border = 0.5

# make sure to also change this in the player script
# if this ever needs to be changed
var camera_height = 17.822
var camera_width = (camera_height/9) * 16

var border_width = (camera_width - camera_height)/2 
var x_min = border_width - (camera_width/2)
var x_max = (camera_width/2) - border_width

var z_min = -(camera_height/2)
var z_max = (camera_height/2)


var speed:float:
	set(value):
		speed = value
		speed_changed()
var direction:Vector3:
	set(value):
		direction = value.normalized()
		direction_changed()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	##BULLET CONTROL##
	if position.x < x_min - leave_border || position.x > x_max + leave_border:
		queue_free()
	if position.z < z_min - leave_border || position.z > z_max + leave_border:
		queue_free()

func direction_changed():
	pass

func speed_changed():
	pass
