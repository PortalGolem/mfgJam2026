class_name StageClear
extends Control
##CONNEXT A SIGNAL FROM THE LEVEL MAN TO _SET_CARD

var fade = true
var fade_timer = 3
var fade_time = 3
var unfade = false
var unfade_timer = 0
var unfade_time = 3
@export var stage_card = 1
var stage_cards = [preload("res://icon.svg"), preload("res://icon.svg"), preload("res://icon.svg")]
var on = false
var check_inputs = false
var all_done = false
signal LARRYLOADTHENEXTSTAGE

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ScoreMan.emit_score.connect(Stella)


func Stella(score, cumulative, total, lives):
	$ScoreDisplay.text = (
"STAGE CLEAR
\nScore = " + str(score/lives) + 
"\n
Lives Left = X" + str(lives) + 
"\n
Cumulative Score = " + str(cumulative) + 
"\n
\nTOTAL = " + str(total)
	)

func _set_card(card):
	stage_card = card
	on = true
	fade = true
	fade_timer = fade_time
	$StageClear.texture = stage_cards[stage_card-1]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	if on == true:
		self.visible = true
		##FADE IN
		if fade == true:
			if fade_timer > 0:
				
				fade_timer -= delta
				self.modulate.a = 1 - (fade_timer/fade_time) 
				
			if fade_timer <= 0:
				check_inputs = true
				fade = false
		#CHECK TO UNLOAD
		if check_inputs == true:
			if Input.is_action_pressed("Shoot"):
				check_inputs = false
				unfade = true
				unfade_timer = unfade_time
		
		#FADE OUT
		if unfade == true:
			if unfade_timer > 0:
				unfade_timer -= delta
				self.modulate.a = (unfade_timer/unfade_time) 
			if unfade_timer <= 0:
				unfade = false
				all_done = true
		
		#FINISH UP
		if all_done == true:
			self.visible = false
			on = false
			all_done = false
			LARRYLOADTHENEXTSTAGE.emit()
	pass
