extends Node

@onready var sceneManager:SceneUtil = $".."
@onready var sampleEnemy:PackedScene = preload("res://src/Objects/Enemies/Enemy.tscn")
@onready var samplePath:Curve3D = preload("res://src/Objects/Enemies/Paths/sampleEnemyPath.tres")
@onready var bullet:PackedScene = preload("res://src/Objects/Bullets/DirectionalBullet.tscn")
@onready var bouncingBullet:PackedScene = preload("res://src/Objects/Bullets/BouncingBullet.tscn")
var boss:PackedScene = preload("res://src/Objects/Bosses/BossSample.tscn")
var bossSpawned:bool = false

func _ready() -> void:
	for i in range(5):
		sceneManager.create_enemy(sampleEnemy, i * 5, 1, samplePath, Vector3(i * -2, 0, -5), 1)
		AudioUtil.play_music(AudioUtil.TRACK.STAGE_1)
	
	#sceneManager.create_boss(boss)
	
	#sceneManager.screen_shake(.01, 2, 4, .001)
	#sceneManager.move_enemy(0, 8, 2, samplePath)
	#sceneManager.enemy_shoot(0, bullet, 10, 2, Vector3(0, 0, 1))
	#sceneManager.queue_shoot_at_progress(1, bullet, .5, 2, Vector3(0, 0, 1))
	#sceneManager.queue_shoot_at_progress(1, bullet, 1, 2, Vector3(0, 0, 1))
	#for i in range(10):
		#sceneManager.create_enemy(sampleEnemy, i * .5, 2, samplePath, Vector3.ZERO)
	#for i in range(25):
		#sceneManager.enemy_shoot(2, bouncingBullet, 15, 3, Vector3(cos((i * PI)/12.5), 0, sin(i * PI/12.5)))
	#sceneManager.queue_destroy_enemy(0)

func _process(delta: float) -> void:
	if not bossSpawned and Input.is_action_just_pressed("ConfirmTerminal"):
		sceneManager.create_boss(boss)
