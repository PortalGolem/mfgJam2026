extends AudioStreamPlayer

var audioStream:AudioStreamPlaybackPolyphonic
var musicAudioStream:AudioStreamPlaybackPolyphonic
var SFXvolume:float = 0
var musicVolume:float
var masterVolume:float
var currentSounds:Array[int] = []
enum TRACK {COLD_AS_ICE_DEMO, STAGE_1, SCARLET_MOON}

var music = [
	preload("res://assets/Music/ColdAsIce.mp3"),
	preload("res://assets/Music/Stage 1.wav"),
	preload("res://assets/Music/Forest Under Full Moon.ogg")
]

var currentMusicID:int

func set_sfx_volume(volume:float):
	SFXvolume = volume

func set_music_volume(volume:float):
	musicVolume = volume

func set_master_volume(volume:float):
	masterVolume = volume

func _ready() -> void:
	max_polyphony = 20
	audioStream = get_stream_playback()
	

func play_sound(audioClip:AudioStream):
	currentSounds.append(audioStream.play_stream(audioClip, 0, SFXvolume))

func stop_all_sounds():
	for id in currentSounds:
		audioStream.stop_stream(id)

# Handle music managment here because we don't need anything verbose right now

func play_music(trackName:TRACK):
	musicAudioStream = get_child(0).get_stream_playback()
	if currentMusicID != audioStream.INVALID_ID:
		musicAudioStream.stop_stream(currentMusicID)
	currentMusicID = musicAudioStream.play_stream(music[trackName], 0, musicVolume)
