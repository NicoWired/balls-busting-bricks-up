extends Node

const MUSIC: AudioStream = preload("res://assets/music/the_arplands.ogg")

var bgm: AudioStreamPlayer = AudioStreamPlayer.new()
var muted: bool = false:
	set(value):
		if value:
			bgm.volume_linear = 0
		else:
			bgm.volume_linear = Config.bgm_volume
		muted = value

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	add_child(bgm)
	bgm.volume_linear = Config.bgm_volume
	Config.bgm_volume_changed.connect(func(x): bgm.volume_linear = x)
	bgm.stream = MUSIC
	bgm.play()
	bgm.finished.connect(func(): bgm.play())

	
