extends Control
##CONNEXT A SIGNAL FROM THE LEVEL MAN TO _SET_CARD

var on_screen_timer = 5
var on_screen_time = 5
@export var stage_card = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _set_card(card):
	stage_card = card
	on_screen_timer = on_screen_time

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var card_node
	if stage_card == 1:
		card_node = $StageCard1
	if stage_card == 2:
		card_node = $StageCard2
	if stage_card == 3:
		card_node = $StageCard3
		
	
	if on_screen_timer >= 0:
		on_screen_timer -= delta
		card_node.visible = true
		card_node.modulate.a = (on_screen_timer/on_screen_time) 
	if on_screen_timer < 0:
		card_node.visible = false
		
	
	
	
	pass
