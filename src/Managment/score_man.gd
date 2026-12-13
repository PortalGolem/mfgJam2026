extends Node

var cumulative_score = 0
var score = 0
var total_score = score + cumulative_score

#multipliers!
var lives = 0

signal emit_score(score, cumulative_score, total_score, lives)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _update_score():
	##GET THE LIVES OF THE PLAYER##
	score = score * lives
	cumulative_score += score
	score = 0
	
	emit_score.emit(score, cumulative_score, total_score, lives)

func _physics_process(delta: float) -> void:
	total_score = score + cumulative_score

func add_score(score_to_add):
	score += score_to_add
	emit_score.emit(score, cumulative_score, total_score, lives)
	
	
	
