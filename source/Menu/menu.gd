class_name Menu
extends CanvasLayer

var bgm_entry: SliderEntry = preload("res://source/Menu/slider_entry.tscn").instantiate()
var sfx_entry: SliderEntry = preload("res://source/Menu/slider_entry.tscn").instantiate()

@onready var menu_entries: VBoxContainer = %MenuEntries

func _ready() -> void:
	visibility_changed.connect(on_visibility_changed)
	
	menu_entries.add_child(bgm_entry)
	bgm_entry.label.text = "BGM"
	bgm_entry.h_slider.value = Config.bgm_volume
	bgm_entry.value_changed.connect(func(x): Config.bgm_volume = x)
	
	menu_entries.add_child(sfx_entry)
	sfx_entry.label.text = "SFX"
	sfx_entry.h_slider.value = Config.sfx_volume
	sfx_entry.value_changed.connect(func(x): Config.sfx_volume = x)

func on_visibility_changed() -> void:
	get_tree().paused = visible
	if not visible:
		Config.save_settings()
