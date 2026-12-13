class_name Boss
extends Node3D

var sceneManager:SceneUtil
@onready var animationTree:AnimationNodeStateMachinePlayback = $AnimationTree["parameters/playback"]
@export var maxHealth:int = 100:
	set(value):
		maxHealth = value
		health = value
var health:int = maxHealth:
	set(value):
		health = clamp(value, 0, health)
		if (healthBar != null):
			healthBar.setHealthPercent(health/maxHealth)
		if health == 0:
			die.emit()
			healthBar.visible = false
			
var timer:int = 0
var healthBar:BossHealthBar

signal die

func _ready() -> void:
	# set up health bar
	print("Tried get parent!")
	print(get_parent().name)
	healthBar = get_tree().get_nodes_in_group("BossHealthBar")[0]

	healthBar.visible = true
	health -= 50

func _damage_box_hit(area):
	health -= 1
	healthBar = get_tree().get_nodes_in_group("BossHealthBar")[0]
	area.queue_free()
