extends Node

@onready var sceneManager:SceneUtil = $".."
@onready var sampleEnemy:PackedScene = preload("res://src/Objects/Enemies/Enemy.tscn")
@onready var samplePath:Curve3D = preload("res://src/Objects/Enemies/Paths/sampleEnemyPath.tres")
@onready var bullet:PackedScene = preload("res://src/Objects/Bullets/DirectionalBullet.tscn")
@onready var bouncingBullet:PackedScene = preload("res://src/Objects/Bullets/BouncingBullet.tscn")
var timer = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var second = 60
	timer += 1
	
	if timer == 10*second:
		sceneManager.create_enemy(sampleEnemy, 0, 2)
	
	
	pass
