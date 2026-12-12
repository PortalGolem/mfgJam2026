class_name PowerBlock
extends Node3D

var bounce_speed = 0.05
var speed_max = 0.1 + bounce_speed
var speed = 0.000001

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var velocity = 0.0
	speed += speed
	speed = clamp(speed, 0, speed_max)
	
	velocity += bounce_speed - speed
	
	position.z += -velocity
	print(position)
	pass
