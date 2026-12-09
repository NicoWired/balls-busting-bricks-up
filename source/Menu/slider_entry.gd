class_name SliderEntry
extends HBoxContainer

signal value_changed

@onready var label: Label = $Label
@onready var h_slider: HSlider = $HSlider

func _ready() -> void:
	h_slider.value_changed.connect(func(x): value_changed.emit(x))
