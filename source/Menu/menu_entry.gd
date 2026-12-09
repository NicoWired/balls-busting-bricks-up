class_name MenuEntry
extends HBoxContainer

signal value_changed


var label: Label = Label.new()

func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(label)
