extends Boss

var directionalBullet:PackedScene = preload("res://src/Objects/Bullets/DirectionalBullet.tscn")
var wavyBullet:PackedScene = preload("res://src/Objects/Bullets/WavyBullets.tscn")

func _ready() -> void:
	super._ready()
	# this sets the starting health. All other health and 
	# damage is controlled by the parent class.
	maxHealth = 200
	# set the timer to 15 to give the player some 
	# breathing room but avoid wating the full time between attacks
	timer = 15
	seed(43110) #set the seed so the same random numbers are always generated


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#  the timer variable is handled for us, you can check its current time and reset it manually
	if health > 150 and timer > 20:
		timer = 0
		#fire a random attack. We can make this deterministic by choosing the same seed.
		var currentAttackPattern:int = randi_range(0, 2)
		if currentAttackPattern == 1:
			AttckPattern1()
		elif currentAttackPattern == 2:
			AttackPattern2()
	elif health > 100 and timer > 15:
		timer = 0
		#fire a random attack. We can make this deterministic by choosing the same seed.
		var currentAttackPattern:int = randi_range(0, 2)
		if currentAttackPattern == 1:
			AttackPattern2()
		elif currentAttackPattern == 2:
			AttackPattern3()
	elif health > 30 and timer > 5:
		timer = 0
		AttackPattern3()

func AttckPattern1():
	print("ATTACK")
	for i in range(20):
		sceneManager.spawn_bullet_with_speed(directionalBullet, Vector3(i - 10, 0, -8), 2, Vector3.BACK)

func AttackPattern2():
	AttckPattern1()

func AttackPattern3():
	AttckPattern1()
