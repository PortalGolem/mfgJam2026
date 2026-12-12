extends Area3D




# This controls damage, health, and invincibility time. 
signal hit(newHealth:int)

#visuals
var gone_time = 1.5
var gone_timer = 0


#this is in seconds
@export var invincibilityTime:float = 4 + gone_time
var invincibilityTimer:float = 0
var currentCollisionCount:int = 0
@export var health:int = 3


func _physics_process(delta: float) -> void:
	print(health)
	if (invincibilityTimer > invincibilityTime):
		#defaults
		var material = $"../MeshInstance3D".get_active_material(0) as StandardMaterial3D
		material.albedo_color.a = 1
		$"../MeshInstance3D".set_surface_override_material(0, material)
		
		#set
		if currentCollisionCount > 0:
			invincibilityTimer = 0
			health -= 1
			hit.emit(health)
			print("HIT!")
			
			gone_timer = gone_time
			
	#do
	else:
		invincibilityTimer += delta
		#rainraingoaway
		gone_timer -= delta
		if gone_timer > 0:
			$"..".visible = false
			$"..".canmove = false
		else:
			$"..".visible = true
			$"..".canmove = true
				
		#write flash code later
		if gone_timer <= 0:
			var material = $"../MeshInstance3D".get_active_material(0) as StandardMaterial3D
			material.albedo_color.a = 0.5
			$"../MeshInstance3D".set_surface_override_material(0, material)
				

func _on_body_entered(_body: Node3D) -> void:
	currentCollisionCount += 1

func _on_body_exited(_body: Node3D) -> void:
	currentCollisionCount -= 1
