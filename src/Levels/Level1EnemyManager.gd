extends Node

@onready var sceneManager:SceneUtil = $".."
##BOSS##
var boss = preload("res://src/Objects/Bosses/Stage1Boss.tscn")

##ENEMIES
@onready var regEnemy:PackedScene = preload("res://src/Objects/Enemies/Enemy.tscn")
@onready var threehpEnemy:PackedScene = preload("res://src/Objects/Enemies/enemy_3hp.tscn")

@onready var bullet:PackedScene = preload("res://src/Objects/Bullets/DirectionalBullet.tscn")
@onready var bouncingBullet:PackedScene = preload("res://src/Objects/Bullets/BouncingBullet.tscn")
@onready var diamondBullet:PackedScene = preload("res://src/Objects/Bullets/bullet_diamond.tscn")

##PATHS##
@onready var samplePath:Curve3D = preload("res://src/Objects/Enemies/Paths/sampleEnemyPath.tres")
@onready var one_down_left:Curve3D = preload("res://src/Objects/Enemies/Paths/1_down_left.tres")
@onready var one_down_right:Curve3D = preload("res://src/Objects/Enemies/Paths/1_down_right.tres")
@onready var one_down:Curve3D = preload("res://src/Objects/Enemies/Paths/1_down.tres")
@onready var one_down_long:Curve3D = preload("res://src/Objects/Enemies/Paths/1_down_long.tres")

func _ready() -> void:
	AudioUtil.play_music(AudioUtil.TRACK.STAGE_1)
	sceneManager.queue_start_dialogue("res://intro.txt", 0)
	
	
	var timer = 0
	
	#COMING DOWN WITH DIAMON BULLETS
	
	floatyEnemyAttack(3, Vector3(0, 0, 0), one_down_left)
	floatyEnemyAttack(5, Vector3(-9, 0, 0), one_down_right)
	floatyEnemyAttack(6, Vector3(3, 0, 0), one_down_left)
	floatyEnemyAttack(7, Vector3(-2, 0, 0), one_down_right)
	floatyEnemyAttack(8, Vector3(-6, 0, 0), one_down_left)
	floatyEnemyAttack(9, Vector3(5, 0, 0), one_down_right)
	floatyEnemyAttack(10, Vector3(3, 0, 0), one_down_left)
	floatyEnemyAttack(13, Vector3(-9, 0, 0), one_down_right)
	floatyEnemyAttack(13, Vector3(3, 0, 0), one_down_left)
	
		##COME DOWN
	var time = 15
	var increment = 3
	for y in 2:
		time += increment
		for i in 4:
			var line_space = 12
			ShootDownEnemyAttack(time, Vector3(1.5 -(line_space/2) + ((i)*(line_space/4)), 0, -12))
		time += increment
		for i in 6:
			var line_space = 18
			ShootDownEnemyAttack(time, Vector3(1-(line_space/2) + ((i)*(line_space/4)), 0, -12))
	
	var benemy1 = bouncyBulletEnemy(30, threehpEnemy, 6, one_down, Vector3(-3, 0, -12), 5, 1, 0.5)
	var benemy2 = bouncyBulletEnemy(30, threehpEnemy, 6, one_down, Vector3(3, 0, -12), 5, 1, 0.5)
	sceneManager.move_enemy(benemy1, 30.5, 4, one_down)
	sceneManager.move_enemy(benemy2, 30.5, 4, one_down)
	
	
	##KAMIKAZES
	var ktime = 38
	for p in 3:
		ktime += 5
		var kamikaze = bouncyBulletEnemy(ktime, threehpEnemy, 7, one_down_long, Vector3(2, 0, -14), 5, 0.7)
		sceneManager.queue_destroy_enemy(kamikaze)
		var kamikaze1 = bouncyBulletEnemy(ktime, threehpEnemy, 7, one_down_long, Vector3(-2, 0, -14), 5, 0.7)
		sceneManager.queue_destroy_enemy(kamikaze1)
		for y in 3:
			var line_space = 10
			var column = y * -2
			for i in 10:
				var enemyID:int = sceneManager.create_enemy(regEnemy, ktime+1, 7, one_down_long, Vector3(-(line_space/2) + ((i)*(line_space/10)), 0, column))
				sceneManager.queue_destroy_enemy(enemyID)
	
	var ptime = 58
	for i in 14:
		ptime += 1.7
		var bullspd = 6
		floatyEnemyAttack(ptime, Vector3(-12, 0, 0), one_down_left, bullspd)
		floatyEnemyAttack(ptime, Vector3(0, 0, 0), one_down_left, bullspd)
		floatyEnemyAttack(ptime, Vector3(-9, 0, 0), one_down_right, bullspd)
		floatyEnemyAttack(ptime, Vector3(3, 0, 0), one_down_left, bullspd)
		floatyEnemyAttack(ptime, Vector3(-2, 0, 0), one_down_right, bullspd)
		floatyEnemyAttack(ptime, Vector3(-6, 0, 0), one_down_left, bullspd)
		floatyEnemyAttack(ptime, Vector3(5, 0, 0), one_down_right, bullspd)
		floatyEnemyAttack(ptime, Vector3(3, 0, 0), one_down_left, bullspd)
		floatyEnemyAttack(ptime, Vector3(-9, 0, 0), one_down_right, bullspd)
		floatyEnemyAttack(ptime, Vector3(3, 0, 0), one_down_left, bullspd)
	
	var ptime2 = 82
	for i in 14:
		ptime2 += 1.7
		var bullspd = 6
		
		if i == 3 || i == 6 || i == 9 || i == 12:
			var poopy = bouncyBulletEnemy(ptime2, threehpEnemy, 4, one_down, Vector3(0, 0, 0), 5, 0.6, 0, 5)
			sceneManager.queue_destroy_enemy(poopy)
		floatyEnemyAttack(ptime2, Vector3(-12, 0, 0), one_down_left, bullspd)
		floatyEnemyAttack(ptime2, Vector3(0, 0, 0), one_down_left, bullspd)
		floatyEnemyAttack(ptime2, Vector3(-9, 0, 0), one_down_right, bullspd)
		floatyEnemyAttack(ptime2, Vector3(3, 0, 0), one_down_left, bullspd)
		floatyEnemyAttack(ptime2, Vector3(-2, 0, 0), one_down_right, bullspd)
		floatyEnemyAttack(ptime2, Vector3(-6, 0, 0), one_down_left, bullspd)
		floatyEnemyAttack(ptime2, Vector3(5, 0, 0), one_down_right, bullspd)
		floatyEnemyAttack(ptime2, Vector3(3, 0, 0), one_down_left, bullspd)
		floatyEnemyAttack(ptime2, Vector3(-9, 0, 0), one_down_right, bullspd)
		floatyEnemyAttack(ptime2, Vector3(3, 0, 0), one_down_left, bullspd)
	
	sceneManager.queue_start_dialogue("res://Larry.txt", 114)
	sceneManager.queue_create_boss(boss, 115)
	


func floatyEnemyAttack(timeOffset:float, position:Vector3, _path, bullspd = 2):
	var enemyID:int = sceneManager.create_enemy(regEnemy, timeOffset, 6, _path, position)
	sceneManager.queue_shoot_at_progress_at_player(enemyID, diamondBullet, .4, bullspd, 0)
	sceneManager.queue_destroy_enemy(enemyID)
func ShootDownEnemyAttack(timeOffset:float, position):
	var enemyID:int = sceneManager.create_enemy(threehpEnemy, timeOffset, 9, one_down, position)
	sceneManager.queue_shoot_at_progress_at_player(enemyID, diamondBullet, 1, 4, 1)
	sceneManager.move_enemy(enemyID, timeOffset + 1.5, 7, one_down)
func bouncyBulletEnemy(time, enemytype, speed, path, position, bullspeed = 4, prog = 1, time_bull = 0, hp = 7):
		var enemyID:int = sceneManager.create_enemy(enemytype, time, speed, path, position, hp)
		var number_of_bull = 13
		for i in range(number_of_bull):
			if i > 0:
				time_bull = 0
			sceneManager.queue_shoot_at_progress(enemyID, bouncingBullet, prog, bullspeed, Vector3(cos((i * PI)/(float(number_of_bull)/float(2))), 0, sin(i * PI/(number_of_bull/2))), time_bull)
		return enemyID
