class_name DragController
extends Control

const X_MARGIN: float = 2

var dragging: bool = false
var direction: int = 0
var drag_start: float

func _physics_process(_delta: float) -> void:
	if dragging:
		if get_local_mouse_position().x > drag_start + X_MARGIN:
			direction = 1
		elif get_local_mouse_position().x < drag_start - X_MARGIN:
			direction = -1
		else:
			direction = 0


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if Input.is_action_just_pressed("left_click"):
			dragging = true
			drag_start = event.position.x
		if Input.is_action_just_released("left_click"):
			dragging = false
			direction = 0
