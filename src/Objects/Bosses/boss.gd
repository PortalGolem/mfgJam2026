class_name Boss
extends Node3D

var sceneManager:SceneUtil
@onready var animationTree:AnimationNodeStateMachinePlayback = $AnimationTree["parameters/playback"]

var Hit_Sound := preload("res://assets/Music/BulletHit.mp3")

var health:int = 100:
	set(value):
		health = clamp(value, 0, maxHealth)
		if (healthBar != null):
			print(maxHealth)
			healthBar.setHealthPercent(float(health)/float(maxHealth))
		if health == 0:
			die.emit()
			healthBar.visible = false
@export var maxHealth:int = 100:
	set(value):
		maxHealth = value
		health =  maxHealth
			
var healthBar:BossHealthBar

signal die

func _ready() -> void:
	# set up health bar
	print("Tried get parent!")
	print(get_parent().name)
	healthBar = get_tree().get_nodes_in_group("BossHealthBar")[0]

	healthBar.visible = true

func _damage_box_hit(area):
	AudioUtil.play_sound(Hit_Sound)
	health -= 1
	area.queue_free()
