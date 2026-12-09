class_name Main
extends Node

@onready var menu: CanvasLayer = $Menu
@onready var level_canvas: CanvasLayer = $LevelCanvas


func _ready() -> void:
	var level: Level = preload("res://source/level/Level.tscn").instantiate()
	level_canvas.add_child(level)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("menu"):
		menu.visible = not menu.visible
	if Input.is_action_just_pressed("mute"):
		GameAudio.muted = not GameAudio.muted
