extends Control
##CONNEXT A SIGNAL FROM THE LEVEL MAN TO _SET_CARD
var CRANK = preload("res://assets/CRAAAAAAAANK.mp3")
var Crank_Sound := preload("res://assets/Music/CRANKING.mp3")
var on_screen_timer = 0
var on_screen_time = 1
var start_x = -1175.0
var end_x = 3040.0



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if on_screen_timer >= 0:
		on_screen_timer -= delta
		position.x = start_x + ((end_x - start_x) * (1 - (on_screen_timer/on_screen_time)) )
	pass


func _on_terminal_level_up_complete() -> void:
	on_screen_timer = on_screen_time
	get_tree().get_nodes_in_group("Manager")[0].screen_shake(0.2, 1.5)
	AudioUtil.play_sound(CRANK)
	AudioUtil.play_sound(Crank_Sound)
	pass # Replace with function body.
