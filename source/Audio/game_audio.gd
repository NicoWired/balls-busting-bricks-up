extends Node

const MUSIC: AudioStream = preload("res://assets/music/the_arplands.ogg")

var bgm: AudioStreamPlayer = AudioStreamPlayer.new()
var muted: bool = false:
	set(value):
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), value)
		muted = value


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	Config.bgm_volume_changed.connect(func(_x): AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("BGM"), Config.bgm_volume))
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("BGM"), Config.bgm_volume)
	
	Config.sfx_volume_changed.connect(func(_x): AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("SFX"), Config.sfx_volume))
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("SFX"), Config.sfx_volume)
	
	add_child(bgm)
	bgm.bus = "BGM"
	bgm.stream = MUSIC
	bgm.play()
	bgm.finished.connect(func(): bgm.play())
