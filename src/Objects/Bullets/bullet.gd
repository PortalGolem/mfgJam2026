class_name Bullet
extends AnimatableBody3D

var speed:float:
	set(value):
		speed = value
		speed_changed()
var direction:Vector3:
	set(value):
		direction = value
		direction_changed()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func direction_changed():
	pass

func speed_changed():
	pass
