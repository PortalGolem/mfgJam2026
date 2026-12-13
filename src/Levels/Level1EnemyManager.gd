extends Node

@onready var sceneManager:SceneUtil = $".."
@onready var sampleEnemy:PackedScene = preload("res://src/Objects/Enemies/Enemy.tscn")
@onready var samplePath:Curve3D = preload("res://src/Objects/Enemies/Paths/sampleEnemyPath.tres")
@onready var one_down_left:Curve3D = preload("res://src/Objects/Enemies/Paths/1_down_left.tres")
@onready var one_down_right:Curve3D = preload("res://src/Objects/Enemies/Paths/1_down_right.tres")
@onready var bullet:PackedScene = preload("res://src/Objects/Bullets/DirectionalBullet.tscn")
@onready var bouncingBullet:PackedScene = preload("res://src/Objects/Bullets/BouncingBullet.tscn")
@onready var diamondBullet:PackedScene = preload("res://src/Objects/Bullets/bullet_diamond.tscn")


func _ready() -> void:
	floatyEnemyAttack(3, Vector3(0, 0, 0), one_down_left)
	floatyEnemyAttack(5, Vector3(0, 0, 0), one_down_right)

func floatyEnemyAttack(timeOffset:float, position:Vector3, _path):
	var enemyID:int = sceneManager.create_enemy(sampleEnemy, timeOffset, 6, _path, position)
	sceneManager.queue_shoot_at_progress_at_player(enemyID, diamondBullet, .4, 1)
	sceneManager.queue_destroy_enemy(enemyID)
