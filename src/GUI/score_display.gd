extends RichTextLabel

var score:int = 0

func _ready():
	ScoreMan.emit_score.connect(Stella)

func Stella(_score, cumulative, total, lives):
	score = total
	text = "[i] SCORE: " + str(total) + "
	\n
	LIVES: <3 <3 <3
	\n
	 BOMBS: 5"
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass
