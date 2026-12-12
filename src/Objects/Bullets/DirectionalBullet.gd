extends Bullet


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position += direction * speed * delta
	

func direction_changed():
	rotation.y = atan(direction.z/direction.x)
