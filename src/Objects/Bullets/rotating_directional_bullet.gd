extends "res://src/Objects/Bullets/DirectionalBullet.gd"
var rotatingDirectional

func direction_changed():
	global_rotation.y = atan(direction.z/direction.x)
