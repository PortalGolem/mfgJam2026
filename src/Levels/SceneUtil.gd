class_name SceneUtil

extends Node3D

class ActionPatern:
	var killQueued:bool = false
	var shoot:bool = false
	var bullet:PackedScene
	var direction:Vector3
	var curve:Curve3D
	var speed:float
	var startTime:float
	var queueProgress:float
	var atPlayer:bool
	var offsetTime:float

class Enemy:
	var direction:Vector3
	var path:Path3D
	var pathFollower:PathFollow3D
	var startTime:float
	var speed:float
	var enemyScene:PackedScene
	var isSpawned:bool
	var actionQueue:Array[ActionPatern] = []

class Event:
	var startTime:float

class ScreenShake:
	extends Event
	var intesity:float
	var timeRemaining:float
	var timeSinceLastShake:float
	var maxShakeSpeed:float

class BossSpawn:
	extends  Event
	var sceneFile:PackedScene

class DialogueEvent:
	extends Event
	var filePath:String

@export var nextScene:String = ""

var currentEnemies:Array[Enemy] = []
var currentPlanets:Array[Bullet] = []
var initialPlanetSpeed:Array[float] = []
var starParticles:GPUParticles3D
var cameraNode:Node3D
var cameraInitalPosition:Vector3
var player:Player
var dialogueManager:Dialogue
var timerPaused:bool

var eventQueue:Array[Event] = []

var timer:float = 0
var currentScene:int = 1

func _ready() -> void:
	starParticles = get_tree().get_nodes_in_group("StarParticles")[0]
	player = get_tree().get_nodes_in_group("Player")[0]
	dialogueManager = get_tree().get_nodes_in_group("Dialogue")[0]
	cameraNode = get_viewport().get_camera_3d() 
	cameraInitalPosition = cameraNode.position
	timer = 0
	dialogueManager.dialogueFinished.connect(end_dialougue)

func _process(delta: float) -> void:
	var eventsToRemove:Array[int] = []
	for i in range(eventQueue.size()):
		if timer < eventQueue[i].startTime:
			continue
		if eventQueue[i] is ScreenShake:
			eventQueue[i].timeRemaining -= delta
			eventQueue[i].timeSinceLastShake += delta
			if eventQueue[i].timeSinceLastShake >= eventQueue[i].maxShakeSpeed:
				cameraNode.position = Vector3(eventQueue[i].intesity * 2 * randf() - eventQueue[i].intesity, cameraInitalPosition.y, eventQueue[i].intesity * 2 * randf() - eventQueue[i].intesity)
				eventQueue[i].timeSinceLastShake = 0
			if eventQueue[i].timeRemaining <= 0:
				eventsToRemove.append(i)
				cameraNode.position = cameraInitalPosition
		elif eventQueue[i] is DialogueEvent:
			start_dialougue(eventQueue[i].filePath)
			eventsToRemove.append(i)
		elif eventQueue[i] is BossSpawn:
			create_boss(eventQueue[i].sceneFile)
			eventsToRemove.append(i)
	eventsToRemove.reverse()
	for i in eventsToRemove: 
		eventQueue.remove_at(i)

func _physics_process(delta: float) -> void:
	if timerPaused:
		return
	timer += delta
	for enemyID in range(currentEnemies.size()):
		
		var enemy = currentEnemies[enemyID]
		
		if (enemy == null):
			continue
		
		if enemy.startTime < timer:
			
			if enemy.isSpawned  == false:
				enemy.isSpawned = true
				add_child.call_deferred(enemy.path)
		
			if enemy.direction == Vector3.ZERO:
				enemy.pathFollower.progress += enemy.speed * delta
			else:
				enemy.pathFollower.position += enemy.direction * enemy.speed * delta
			
			if enemy.actionQueue.size() == 0:
				continue
			
			var nextAction:ActionPatern = enemy.actionQueue[0]
			if nextAction.killQueued:
				if enemy.pathFollower.progress_ratio >= 1.0:
					remove_child(enemy.path)
					enemy.path.queue_free()
					enemy.isSpawned = false
					currentEnemies[enemyID] = null
			elif nextAction.startTime <= timer and nextAction.queueProgress <= enemy.pathFollower.progress_ratio and enemy.actionQueue.size() > 0:
				if nextAction.offsetTime > 0:
					nextAction.startTime = timer + nextAction.offsetTime
					nextAction.offsetTime = 0
					continue
				if nextAction.shoot:
					var bullet:Bullet = nextAction.bullet.instantiate()
					add_child(bullet)
					bullet.global_position = enemy.pathFollower.global_position
					bullet.speed = nextAction.speed
					if nextAction.atPlayer:
						bullet.direction = get_player_position() - enemy.pathFollower.global_position
					else :
						bullet.direction = nextAction.direction
					enemy.actionQueue.remove_at(0)
				else:
					enemy.path.global_position = enemy.pathFollower.global_position - enemy.path.curve.get_point_position(0)
					enemy.path.curve = nextAction.curve
					enemy.speed = nextAction.speed
					enemy.pathFollower.progress = 0
					enemy.actionQueue.remove_at(0)

#func getEnemyFromBank(enemy:PackedScene) -> Enemy:
	#for e in range(enemyBank.size()):
		#var currentEnemy = enemyBank[e]
		#if currentEnemy.enemyScene == enemy:
			#enemyBank.remove_at(e)
			#return currentEnemy
	#return null

func create_enemy(enemyScene:PackedScene, startTime:float, speed:float, moveCurve:Curve3D, startPosition:Vector3, health:int = 1) -> int:

	#var enemy:Enemy = getEnemyFromBank(enemyScene)
	
	#if (enemy != null):
		#currentEnemies.append(enemy)
		#var newEnemy = currentEnemies[currentEnemies.size() - 1]
		#newEnemy.direction = Vector3.ZERO
		#newEnemy.speed = speed
		#newEnemy.startTime = startTime
		#newEnemy.enemyScene = enemyScene
		#newEnemy.path.curve = moveCurve
		#newEnemy.path.position = startPosition
	#else:
	currentEnemies.append(Enemy.new())
	var newEnemy = currentEnemies[currentEnemies.size() - 1]
	newEnemy.direction = Vector3.ZERO
	newEnemy.path = enemyScene.instantiate()
	newEnemy.pathFollower = newEnemy.path.get_child(0)
	newEnemy.speed = speed
	newEnemy.startTime = startTime
	newEnemy.enemyScene = enemyScene
	newEnemy.path.curve = moveCurve
	newEnemy.path.position = startPosition
	newEnemy.path.connect("die", _enemy_die)
	newEnemy.path.idNum = currentEnemies.size() - 1
	newEnemy.path.hp = health
	
	return currentEnemies.size() - 1

func move_enemy(enemyID:int, startTime:float, speed:float, moveCurve:Curve3D):
	var enemy:Enemy = currentEnemies[enemyID]
	if (enemy == null):
		return
	enemy.actionQueue.append(ActionPatern.new())
	var enemyAction:ActionPatern = enemy.actionQueue[-1]
	
	enemyAction.curve = moveCurve
	enemyAction.speed = speed
	enemyAction.startTime = startTime
	
func queue_destroy_enemy(enemyID:int):
	var enemy:Enemy = currentEnemies[enemyID]
	
	if enemy == null:
		return
	
	enemy.actionQueue.append(ActionPatern.new())
	enemy.actionQueue[-1].killQueued = true

func queue_shoot_at_progress(enemyID:int, bullet:PackedScene, progress:float, speed:float, direction:Vector3, timeOffset:float = 0):
	var enemy = currentEnemies[enemyID]
	
	if enemy == null:
		return

	enemy.actionQueue.append(ActionPatern.new())
	var newAction:ActionPatern = enemy.actionQueue[-1]
	
	newAction.shoot = true
	newAction.queueProgress = progress
	newAction.speed = speed
	newAction.bullet = bullet
	newAction.direction = direction
	newAction.offsetTime = timeOffset

func queue_shoot_at_progress_at_player(enemyID:int, bullet:PackedScene, progress:float, speed:float, timeOffset:float = 0):
	var enemy = currentEnemies[enemyID]
	
	if enemy == null:
		return

	enemy.actionQueue.append(ActionPatern.new())
	var newAction:ActionPatern = enemy.actionQueue[-1]
	
	newAction.shoot = true
	newAction.queueProgress = progress
	newAction.speed = speed
	newAction.bullet = bullet
	newAction.atPlayer = true
	newAction.offsetTime = timeOffset

func enemy_shoot(enemyID:int, bullet:PackedScene, startTime:float, speed:float, direction:Vector3):
	var enemy = currentEnemies[enemyID]
	
	if enemy == null:
		return

	enemy.actionQueue.append(ActionPatern.new())
	var newAction:ActionPatern = enemy.actionQueue[-1]
	
	newAction.shoot = true
	newAction.startTime = startTime
	newAction.speed = speed
	newAction.bullet = bullet
	newAction.direction = direction

func _enemy_die(idNumber:int):
	currentEnemies[idNumber] = null

func queue_create_boss(bossScene:PackedScene, startTime:float):
	eventQueue.append(BossSpawn.new())
	var index:int = eventQueue.size() - 1
	eventQueue[index].sceneFile = bossScene
	eventQueue[index].startTime = startTime

func create_boss(bossScene:PackedScene):
	var newBossScene:Boss = bossScene.instantiate()
	newBossScene.sceneManager = self
	add_child(newBossScene)

func spawn_bullet_with_speed(bullet:PackedScene, spawnPosition:Vector3, speed:float, direction:Vector3):
	var newBullet:Bullet = spawn_bullet(bullet, spawnPosition)
	newBullet.speed = speed
	newBullet.direction = direction

func spawn_bullet(bullet:PackedScene,  spawnPosition:Vector3) -> Node3D:
	var newBullet:Bullet = bullet.instantiate()
	add_child(newBullet)
	newBullet.global_position = spawnPosition
	
	return newBullet

func spawn_planet(planet:PackedScene, spawnPosition:Vector3, speed:float):
	var newPlanet:Bullet = spawn_bullet(planet, spawnPosition)
	newPlanet.speed = speed
	currentPlanets.append(newPlanet)
	initialPlanetSpeed.append(speed)

func boss_die():
	# Here is where the code should go for the end of the level.
	ScoreMan._update_score()
	var stageClear:StageClear = get_tree().get_first_node_in_group("StageClear")
	stageClear._set_card(currentScene)
	stageClear.LARRYLOADTHENEXTSTAGE.connect(load_next_scene)
	
	
func load_next_scene():
	var nextScene:Node = load(nextScene).instantiate()
	get_parent().add_child(nextScene)
	queue_free()

func set_background_scroll_speed(newSpeedScale:float):
	starParticles.speed_scale = newSpeedScale

func set_planet_scroll_speed_multiplier(speedMultiplier:float):
	for i in range(initialPlanetSpeed.size()):
		currentPlanets[i].speed = speedMultiplier * initialPlanetSpeed[i]

func screen_shake(intensity:float, duration:float = 2, shakeSpeed:float = 0, startTime:float = 0):
	eventQueue.append(ScreenShake.new())
	var index = -1
	eventQueue[index].startTime = startTime
	eventQueue[index].timeRemaining = duration
	eventQueue[index].intesity = intensity
	eventQueue[index].maxShakeSpeed = shakeSpeed

func queue_start_dialogue(dialoguePath:String, startTime:float):
	eventQueue.append(DialogueEvent.new())
	eventQueue[-1].startTime = startTime
	eventQueue[-1].filePath = dialoguePath
	
func start_dialougue(dialoguePath:String):
	timerPaused = true
	player.get_child(1).invincibilityStatus = true
	dialogueManager.text_file = dialoguePath
	
	

func end_dialougue():
	timerPaused = false
	player.get_child(1).invincibilityStatus = false

func get_player_position() -> Vector3:
	return player.global_position

func get_player_node() -> Node3D:
	return player
