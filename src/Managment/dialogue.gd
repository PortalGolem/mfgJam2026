extends Control

@onready var textbox = $Box/MarginContainer/RichTextLabel

var text = ["WOW I AM SOOOO GAY WHAT", "haiahaihaiiaa", "I DONT LIKE GAYS SO FUUUUCK YOU BITCH."]
var page = 0


var char = 0
var char_spd = 0.1

var text_snd = null

var in_use = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var print = "helloworld"
	var helloworld = print
	print(helloworld)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if in_use == false:
		$Box.visible = false
		if text != []:
			in_use = true
	
	if in_use == true:
		var char_max = text[page].length()
		var page_max = text.size()-1
		print(page_max)
		
		#add to the char amount
		char += char_spd
		char = clamp(char, 0, char_max)
		
		#print out
		textbox.text = text[page].substr(0, char)
		
		#behaviours on button press
		if Input.is_action_just_pressed("Shoot"):
			if char < char_max:
				char = char_max
			else:
				if page < page_max:
					page += 1
					char = 0
				else:
					in_use = false
					text = []
	
	
	
	pass
