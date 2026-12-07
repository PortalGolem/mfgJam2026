class_name SceneUtil

extends Node3D

@export var enemyBankSize:int
var enemyBank:Array[Enemy]

class Enemy:
	var direction:Vector3
	var path:Path3D
	var pathFollower:PathFollow3D
	var startTime:float
	var speed:float
	var enemyScene:PackedScene

var currentEnemies:Array[Enemy] = []

var timer:float = 0

func _ready() -> void:
	timer = 0

func _physics_process(delta: float) -> void:
	timer += delta
	for enemyID in range(currentEnemies):
		var enemy = currentEnemies[enemyID]
		
		if enemy.direction == Vector3.ZERO:
			enemy.pathFollower.progress += enemy.speed * delta
		else:
			enemy.pathFollower.position += enemy.direction * enemy.speed * delta
		
		if enemy.pathFollower.progress_ratio >= 1.0:
			remove_child(enemy.path)
			enemyBank.append(enemy)
			currentEnemies.remove_at(enemyID)

func destroy_enemy(enemy):
	pass

func getEnemyFromBank(enemy:PackedScene) -> Enemy:
	for e in range(enemyBank.size()):
		var currentEnemy = enemyBank[e]
		if currentEnemy.enemyScene == enemy:
			enemyBank.remove_at(e)
			return currentEnemy
	return null

func create_enemy(enemyScene:PackedScene, startTime:float, speed:float, moveCurve:Curve3D):

	var enemy:Enemy = getEnemyFromBank(enemyScene)
	
	if (enemy != null):
		currentEnemies.append(enemy)
		var newEnemy = currentEnemies[currentEnemies.size() - 1]
		newEnemy.direction = Vector3.ZERO
		newEnemy.speed = speed
		newEnemy.startTime = startTime
		newEnemy.enemyScene = enemyScene
		
	else:
		currentEnemies.append(Enemy.new())
		var newEnemy = currentEnemies[currentEnemies.size() - 1]
		add_child(newEnemy.path)
		newEnemy.direction = Vector3.ZERO
		newEnemy.path = enemyScene.instantiate()
		newEnemy.pathFollower = newEnemy.get_child(0)
		newEnemy.speed = speed
		newEnemy.startTime = startTime
		newEnemy.enemyScene = enemyScene
