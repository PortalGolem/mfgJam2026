extends Node

@onready var sceneManager:SceneUtil = $".."
@onready var sampleEnemy:PackedScene = preload("res://src/Objects/Enemies/Enemy.tscn")
@onready var samplePath:Curve3D = preload("res://src/Objects/Enemies/Paths/sampleEnemyPath.tres")
@onready var downPath:Curve3D = preload("res://src/Objects/Enemies/Paths/down.tres")
@onready var bullet:PackedScene = preload("res://src/Objects/Bullets/DirectionalBullet.tscn")
@onready var bouncingBullet:PackedScene = preload("res://src/Objects/Bullets/BouncingBullet.tscn")
@onready var diamondBullet:PackedScene = preload("res://src/Objects/Bullets/bullet_diamond.tscn")


func _ready() -> void:
	floatyEnemyAttack(1, Vector3(.1, 0, 0))

func floatyEnemyAttack(timeOffset:float, position:Vector3):
	var enemyID:int = sceneManager.create_enemy(sampleEnemy, timeOffset, 3, downPath, position)
	sceneManager.queue_shoot_at_progress_at_player(enemyID, diamondBullet, .5, 2)
	for i in range(10):
		sceneManager.create_enemy(sampleEnemy, timeOffset, 3, downPath, position * i)
	sceneManager.queue_destroy_enemy(enemyID)
