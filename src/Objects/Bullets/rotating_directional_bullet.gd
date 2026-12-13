extends "res://src/Objects/Bullets/DirectionalBullet.gd"
var rotatingDirectional

func direction_changed():
	look_at(direction)
