extends Path3D

signal die
var idNum:int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_3d_area_entered(area: Area3D) -> void:
	# do death/damage here. This is called when hit by a bullet.
	die.emit(idNum)
	self.queue_free()
