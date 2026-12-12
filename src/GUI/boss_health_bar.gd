class_name BossHealthBar
extends Control

@onready var healthPanel:Panel = $Background/MarginContainer/Panel
@onready var healthPanelMaxSize:float = healthPanel.custom_minimum_size.x

var healthPercent:float = 1.0
	
func enableHealthBar():
	visible = true

func disableHealthBar():
	visible = false

func setHealthPercent(value:float):
	healthPercent = clamp(value, 0, 1.0)
	if not healthPanel == null:
		healthPanel.set_custom_minimum_size(Vector2(healthPanelMaxSize * healthPercent, 0))
	else:
		call_deferred("setHealthPercent", value)
