extends "res://src/Objects/Bullets/DirectionalBullet.gd"

var timeTillExplosion:float
var projectiles:PackedScene
var projectileCount:int
var projectileSpeed:float
var parent:Node
func _ready() -> void:
	parent = get_parent()

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	timeTillExplosion -= delta
	if timeTillExplosion < 0:
		for i:int in range(projectileCount):
			var projectile = projectiles.instantiate()
			parent.add_child(projectile)
			projectile.speed = projectileSpeed
			projectile.direction = Vector3(cos(2*PI/float(i)), 0, sin(2*PI/float(i)))
		queue_free()
