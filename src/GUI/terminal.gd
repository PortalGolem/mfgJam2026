class_name Terminal
extends Control

var terminalActive = false
@onready var textLabel:RichTextLabel = $Panel/RichTextLabel

var currentCharacterCount = 0
var currentText:String = "Hello there!"
var defaultText:String
var terminalAcceptingInput = false

var randomMessages := ["Cooling thrusters", "Reloading Amunition", "Conversing with family", "Charging Solar shields", "Decrypting Data"]
@export var crankMessages := [
	"stablize quatum processors", 
	"fry brain cells to appease mind god",
	"release governmental allegiances", 
	"make a subtle allusion to ULTRAKILL", 
	"echo hello world",	
	"sudo apt install pacman",
	"replenish caffine iv",
	"issue command \"feed Mr. Chuddles the hampster\"",
	"remove chewing gum from foot blaster",
	"prepare instant ramen",
	"crank it up"]
var randomMessageTimer:float = 0.0
var randomMessageRate:float = 1.0
var terminalClear:bool = false
var currentLevel:int = 0

signal levelUpComplete

const ARROW_KEYS := [KEY_LEFT, KEY_UP, KEY_RIGHT, KEY_DOWN, KEY_TAB, KEY_ENTER]

func _ready() -> void:
	defaultText = textLabel.text

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Terminal"):
		if (terminalActive):
			terminalActive = false
			currentCharacterCount = 0
			textLabel.text = defaultText
		elif terminalAcceptingInput:
			terminalActive = true
			textLabel.text = ""
	elif event.is_action_pressed("ConfirmTerminal") and currentCharacterCount > len(currentText):
		# check if the player has completed the terminal check
		currentCharacterCount = 0
		levelUpComplete.emit()
		terminalActive = false
		terminalAcceptingInput = false
		terminalClear = false
		randomMessageTimer = 0
		textLabel.text = textLabel.text + "\nCrank setup complete. Ready to crank it up..."
	elif terminalActive and event is InputEventKey and event.pressed and event.keycode not in ARROW_KEYS:
		# check for any keyboard input and update terminal
		currentCharacterCount += 3
		textLabel.text = currentText.left(currentCharacterCount)
		
func _process(delta: float) -> void:
	if not terminalAcceptingInput:
		randomMessageTimer += delta
		if randomMessageTimer > randomMessageRate:
			if not terminalClear:
				terminalClear = true
				textLabel.text = ""
			
			textLabel.text = textLabel.text + randomMessages.pick_random() + "\n"
			randomMessageTimer -= randomMessageRate

func _blood_ready():
	currentText = crankMessages[currentLevel]
	currentLevel += 1
	textLabel.text = defaultText
	terminalAcceptingInput = true
