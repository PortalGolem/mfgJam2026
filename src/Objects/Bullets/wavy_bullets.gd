extends "res://src/Objects/Bullets/DirectionalBullet.gd"

var timer:float
@export var waveAmmount:float = 1

func _physics_process(delta: float) -> void:
	timer += delta
	position += cos(timer) * direction.cross(Vector3.UP) * waveAmmount
	super._physics_process(delta)
