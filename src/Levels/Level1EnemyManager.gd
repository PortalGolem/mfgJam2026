extends Node

@onready var sceneManager:SceneUtil = $".."
@onready var sampleEnemy:PackedScene = preload("res://src/Objects/Enemies/Enemy.tscn")

@onready var bullet:PackedScene = preload("res://src/Objects/Bullets/DirectionalBullet.tscn")
@onready var bouncingBullet:PackedScene = preload("res://src/Objects/Bullets/BouncingBullet.tscn")
@onready var diamondBullet:PackedScene = preload("res://src/Objects/Bullets/bullet_diamond.tscn")
##PATHS##
@onready var samplePath:Curve3D = preload("res://src/Objects/Enemies/Paths/sampleEnemyPath.tres")
@onready var one_down_left:Curve3D = preload("res://src/Objects/Enemies/Paths/1_down_left.tres")
@onready var one_down_right:Curve3D = preload("res://src/Objects/Enemies/Paths/1_down_right.tres")
@onready var one_down:Curve3D = preload("res://src/Objects/Enemies/Paths/1_down.tres")

func _ready() -> void:
	##COME DOWN
	for i in 4:
		var line_space = 12
		ShootDownEnemyAttack(0, Vector3(1.5 -(line_space/2) + ((i)*(line_space/4)), 0, -12))
	ShootDownEnemyAttack(1, Vector3(0, 0, -12))
	
	
	#COMING DOWN WITH DIAMON BULLETS
	
	#floatyEnemyAttack(3, Vector3(0, 0, 0), one_down_left)
	#floatyEnemyAttack(5, Vector3(-9, 0, 0), one_down_right)
	#floatyEnemyAttack(6, Vector3(3, 0, 0), one_down_left)
	#floatyEnemyAttack(7, Vector3(-2, 0, 0), one_down_right)
	#floatyEnemyAttack(8, Vector3(-6, 0, 0), one_down_left)
	#floatyEnemyAttack(9, Vector3(5, 0, 0), one_down_right)
	#floatyEnemyAttack(10, Vector3(3, 0, 0), one_down_left)
	#floatyEnemyAttack(13, Vector3(-9, 0, 0), one_down_right)
	#floatyEnemyAttack(13, Vector3(3, 0, 0), one_down_left)
	
	

func floatyEnemyAttack(timeOffset:float, position:Vector3, _path):
	var enemyID:int = sceneManager.create_enemy(sampleEnemy, timeOffset, 6, _path, position)
	sceneManager.queue_shoot_at_progress_at_player(enemyID, diamondBullet, .4, 2, 0)
	sceneManager.queue_destroy_enemy(enemyID)
func ShootDownEnemyAttack(timeOffset:float, position):
	var enemyID:int = sceneManager.create_enemy(sampleEnemy, timeOffset, 7, one_down, position)
	sceneManager.queue_shoot_at_progress_at_player(enemyID, diamondBullet, 1, 4, 1)
	sceneManager.move_enemy(enemyID, timeOffset + 1.5, 7, one_down)
