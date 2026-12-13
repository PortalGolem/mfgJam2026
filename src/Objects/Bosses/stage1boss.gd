extends Boss

var directionalBullet :PackedScene = preload("res://src/Objects/Bullets/DirectionalBullet.tscn")
var bouncingBullet:PackedScene = preload("res://src/Objects/Bullets/BouncingBullet.tscn")

var poop:float
var poopy = false
var increment = 0.3
var timer = 0.1
var peepee:float

func _ready() -> void:
	super._ready()
	AudioUtil.play_music(AudioUtil.TRACK.SCARLET_MOON)
	# this sets the starting health. All other health and 
	# damage is controlled by the parent class.
	maxHealth = 1000
	# set the timer to 15 to give the player some 
	# breathing room but avoid wating the full time between attacks
	poop = 15
	 #set the seed so the same random numbers are always generated


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	poop += delta
	timer += delta
	peepee += delta
	
	#  the timer variable is handled for us, you can check its current time and reset it manually
	if health >= 500 && health <= 1000:
		AttackPattern1()
	if health >= 0 && health <= 500:
		AttackPattern2()
	elif health < 0:
		get_tree().get_first_node_in_group("WinScreen").visible = true
		queue_free()

func AttackPattern1():
	##setup switching between rotating and not rotating
	var increment_amount = 0.6
	if timer < 5:
		increment += increment_amount
	if timer > 5:
		pass
	if timer > 10:
		timer = 0
	
	if poop > 0.4:
		poop = 0
		poopy = !poopy
		var spread = 1.5
		var spread_vector = Vector3(randf_range(-spread, spread), randf_range(-spread, spread), randf_range(-spread, spread))
		if poopy:
			for i in range(20):
				sceneManager.spawn_bullet_with_speed(directionalBullet, position -spread_vector, 7, Vector3(cos(((i+ increment) * PI)/(20/2)), 0, sin((i + increment) * PI/(20/2))))
		if !poopy:
			for i in range(20):
				sceneManager.spawn_bullet_with_speed(directionalBullet, position-spread_vector, 7, Vector3(cos(((i-0.5 + increment) * PI)/(20/2)), 0, sin((i-0.5 + increment) * PI/(20/2))))
		

func AttackPattern2():
	var increment_amount = 0.01
	increment += increment_amount 
	if timer > 0.3:
		timer = 0
		for i in 4:
			var rotation = i*45
			sceneManager.spawn_bullet_with_speed(directionalBullet, position, 10,Vector3(cos(((rotation + increment) * PI)/(20/2)), 0, sin((rotation + increment) * PI/(20/2))))
	
	if poop > 3:
		poop = 0
		for i in range(40):
			sceneManager.spawn_bullet_with_speed(directionalBullet, position , 2, Vector3(cos(((i) * PI)/(40/2)), 0, sin((i) * PI/(40/2))))
	pass

func AttackPattern3():
	pass
