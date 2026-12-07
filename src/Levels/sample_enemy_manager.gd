extends Node

@onready var sceneManager:SceneUtil = $".."
@onready var sampleEnemy:PackedScene = preload("res://src/Objects/Enemies/Enemy.tscn")
@onready var samplePath:Curve3D = preload("res://src/Objects/Enemies/Paths/sampleEnemyPath.tres")

func _ready() -> void:
	for i in range(5):
		sceneManager.create_enemy(sampleEnemy, i * 2, 1, samplePath, Vector3.LEFT * i * 2)
	
	sceneManager.move_enemy(0, 8, 2, samplePath)
	sceneManager.queue_destroy_enemy(0)
