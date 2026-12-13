extends Path3D

signal die
var idNum:int
@export var hp = 1
var score = 50
var bowser:float

var Hit_Sound := preload("res://assets/Music/BulletHit.mp3")

var block_types = [preload("res://src/Objects/Enemies/Power Blocks/PowerBlock.tscn"), preload("res://src/Objects/Enemies/Power Blocks/ScoreBlock.tscn")]
var block_picked = preload("res://src/Objects/Enemies/Power Blocks/PowerBlock.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	block_picked = block_types.pick_random()
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	bowser += delta
	if bowser >= 0.075:
		$"PathFollow3D/Basic Enemy - pose export_001".rotation.x += deg_to_rad(30)
		bowser = 0
	pass


func _on_area_3d_area_entered(area: Area3D) -> void:
	# do death/damage here. This is called when hit by a bullet.
	AudioUtil.play_sound(Hit_Sound)
	hp -= 1
	area.queue_free()
	
	if hp < 0:
		die.emit(idNum)
		self.queue_free()
		
		var block = block_picked.instantiate()
		get_parent_node_3d().add_child(block)
		block.global_position = $PathFollow3D.global_position
		#add score
		ScoreMan.add_score(score)
	
	
