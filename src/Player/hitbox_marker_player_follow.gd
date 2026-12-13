extends MeshInstance3D

@export var enabled = true
@onready var player:Node3D = $"../.."
@onready var playerConnection:Node3D = $"../../Point"
var offset:Vector3 = Vector3.ZERO

func _ready() -> void:
	offset = Vector3(0, global_position.y - player.global_position.y, 0)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if enabled:
		global_position = player.global_position + offset
	else:
		global_position = playerConnection.global_position
