class_name Announcements
extends CanvasLayer

@onready var main_label: Label = $LabelsContainer/MainLabel
@onready var bottom_label: Label = $LabelsContainer/BottomLabel


func set_label(message: String) -> void:
	main_label.text = message

func game_over() -> void:
	visible = true
	get_tree().paused = true
	main_label.text = "GAME OVER"
	bottom_label.text =  "PRESS SPACE TO PLAY AGAIN"
