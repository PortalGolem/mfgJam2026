extends Node

@export var DEBUG_SCENE:int = -1

var scenePaths := [
	"res://src/Levels/SampleScene.tscn",
	"res://src/Levels/Level1.tscn"
]

@onready var levelsRoot:Node3D = $Level
@onready var enemiesRoot:Node3D = $Enemies
@onready var playerRoot:Node3D = $Player

signal pause_game(isPausing:bool)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# load the player and UI assets
	
	# try load debug level
	
	if DEBUG_SCENE != -1:
		load_scene(DEBUG_SCENE)
	else:
		# load the main menu
		pass
	
	
	pass # Replace with function body.

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Pause"):
		pause_game.emit(true)


func load_scene(sceneID:int) -> void:
	#check if scene ID is valid
	
	assert(sceneID <= scenePaths.size())
	assert(sceneID >= 0)
	
	# display loading screen
	
	# load the whole scene
	
	var loadedScene = load(scenePaths[sceneID]).instantiate()
	# loop through all enemies in scene and load their assets
	
	$Level.add_child(loadedScene)
	
	# add the assets to the main scene
	
	
	
	pass

func unpause_game():
	pause_game.emit(false)
