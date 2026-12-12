class_name Boss
extends Node3D

var sceneManager:SceneUtil
@onready var animationTree:AnimationNodeStateMachinePlayback = $AnimationTree["parameters/playback"]
@export var maxHealth:float = 100
var health:float = 100:
	set(value):
		health = clamp(value, 0, health)
		healthBar.setHealthPercent(health/maxHealth)
		if health == 0:
			die.emit()
var timer:int = 0
var healthBar:BossHealthBar

signal die

func _ready() -> void:
	# set up health bar
	healthBar = get_tree().get_nodes_in_group("BossHealthBar")[0]
	healthBar.visible = true
	health -= 50
