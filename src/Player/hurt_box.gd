extends Area3D




# This controls damage, health, and invincibility time. 
signal hit(newHealth:int)
signal hitPowerBlock
signal hitScoreBlock

#visuals
var gone_time = 1.5
var gone_timer = 0
var invincibilityStatus:bool


#this is in seconds
@export var invincibilityTime:float = 4 + gone_time
var invincibilityTimer:float = 0
var currentCollisionCount:int = 0
@export var health:int = 100000

var Death_Sound := preload("res://assets/Music/PlayerDeath.mp3")


func _physics_process(delta: float) -> void:
	if (invincibilityTimer > invincibilityTime) and not invincibilityStatus:
		#defaults
		for i:int in range(4):
			var material = $"../ChironFullModel".get_child(i).get_child(0).get_active_material(0) as StandardMaterial3D
			material.albedo_color = Color(1, 1, 1, 1)
			$"../ChironFullModel".get_child(i).get_child(0).set_surface_override_material(0, material)
		
		#set
		if currentCollisionCount > 0:
			AudioUtil.play_sound(Death_Sound)
			invincibilityTimer = 0
			health -= 1
			hit.emit(health)
			ScoreMan.lives = health
			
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
			for i:int in range(4):
				var material = $"../ChironFullModel".get_child(i).get_child(0).get_active_material(0) as StandardMaterial3D
				material.albedo_color = Color(0.5, 0.5, 0.5, 1.0)
				$"../ChironFullModel".get_child(i).get_child(0).set_surface_override_material(0, material)
				
				
func _on_body_entered(_body: Node3D) -> void:
	if _body.get_parent_node_3d() is ScoreBlock:
		hitScoreBlock.emit()
		_body.queue_free()
	elif _body.get_parent_node_3d() is PowerBlock:
		hitPowerBlock.emit()
		_body.queue_free()
	else:
		currentCollisionCount += 1

func _on_body_exited(_body: Node3D) -> void:
	if not _body.get_parent_node_3d() is PowerBlock:
		currentCollisionCount -= 1
