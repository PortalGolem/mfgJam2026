class_name Dialogue
extends Control

@onready var textbox = $Box/MarginContainer/RichTextLabel

var text_file = "res://example.txt"
var text_file_current = "res://example.txt"
var text_content = ""

var text = ["WOW I AM SOOOO GAY WHAT", "haiahaihaiiaa"]
var character = ["res://icon.svg"]
var character_left = ""
var character_right = ""
##FALSE IS LEFT TRUE IS RIGHT
var highlight = false
@onready var character_left_portrait:TextureRect = $Box/LeftPortrait
@onready var character_right_portrait:TextureRect = $Box/RightPortrait

var page = 0

signal dialogueFinished


var char = 0
var char_spd = 0.3

var text_snd = null

var in_use = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var print = "helloworld"
	var helloworld = print
	print(helloworld)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	#text parsing
	if text_file_current != text_file:
		text_file_current = text_file
		text_content = FileAccess.open(text_file_current, FileAccess.READ)
		text = []
		character = []
		$Box.visible = true
		in_use = true
		
		var poop = 0
		while not text_content.eof_reached(): # iterate through all lines until the end of file is reached
			var line:String = text_content.get_line()
			
			#check if its dialogue
			if (line.left(1) == '"'):
				text.append(line.substr(1, -1))
				poop += 1
				#set char index to "" cus im fucking dumb
				character.append("")
			
			if (line.left(1) == '*'):
				character[poop-1] = line.substr(1, -1)
				pass
	
	
	#displaying
	if in_use == true:
		
		##TEXT TEXT TEXT TEXT##
		var char_max = text[page].length()
		var page_max = text.size()-1
		
		#add to the char amount
		char += char_spd
		char = clamp(char, 0, char_max)
		
		#print out
		textbox.text = text[page].substr(0, char)
		
		##FACES FACES FACES FACES##
		#sort new faces onto the left/right
		if character[page] != "" :
			var pee = 1
			while character[page][pee] != '*' :
				pee += 1
			
			var shit = character[page].substr(0, pee)
			
			if character[page][pee+1] == 'L':
				print("set up character left")
				character_left = shit
				character_left_portrait.texture = load(character_left)
				highlight = false
				character_left_portrait.modulate = Color(1.0, 1.0, 1.0, 1.0)
				character_right_portrait.modulate = Color(0.5, 0.5, 0.5, 1)
			else:
				print("set up character right")
				character_right = shit
				character_right_portrait.texture = load(character_right)
				highlight = true
				character_right_portrait.modulate = Color(1.0, 1.0, 1.0, 1.0)
				character_left_portrait.modulate = Color(0.5, 0.5, 0.5, 1)
				
		
		##display the faces
		var z = 10
		var x_left = -10
		var x_right = 10
		
		#behaviours on button press
		if Input.is_action_just_pressed("Shoot"):
			if char < char_max:
				char = char_max
			else:
				if page < page_max:
					page += 1
					char = 0
				else:
					$Box.visible = false
					dialogueFinished.emit()
	
	
	
	pass
