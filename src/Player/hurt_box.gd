extends Area3D




# This controls damage, health, and invincibility time. 
signal hit(newHealth:int)

#this is in seconds
@export var invincibilityTime:float = 4
var invincibilityTimer:float = 0
var currentCollisionCount:int = 0
@export var health:int = 3

func _physics_process(delta: float) -> void:
	if (invincibilityTimer > invincibilityTime):
		if currentCollisionCount > 0:
			invincibilityTimer = 0
			health -= 1
			hit.emit(health)
			print("HIT!")
	else:
		invincibilityTimer += delta

	


func _on_body_entered(_body: Node3D) -> void:
	currentCollisionCount += 1

func _on_body_exited(_body: Node3D) -> void:
	currentCollisionCount -= 1
