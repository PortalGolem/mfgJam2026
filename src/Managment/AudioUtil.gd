extends AudioStreamPlayer

var audioStream:AudioStreamPlaybackPolyphonic
var SFXvolume:float = 0
var currentSounds:Array[int] = []

#var 

var currentMusicID:int

func set_sfx_volume(volume:float):
	SFXvolume = volume

func _ready() -> void:
	max_polyphony = 20
	audioStream = get_stream_playback()

func play_sound(audioClip:AudioStream):
	currentSounds.append(audioStream.play_stream(audioClip, 0, SFXvolume))

func stop_all_sounds():
	for id in currentSounds:
		audioStream.stop_stream(id)

# Handle music managment here because we don't need anything verbose right now

func play_music(trackName:String):
	#if 
	pass
