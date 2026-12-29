class_name SocialEntry
extends TextureButton

@export var button_texture: Texture2D
@export var url: String

func _ready() -> void:
	texture_normal = button_texture
	texture_hover = button_texture
	texture_pressed = button_texture
	texture_focused = button_texture
	
	button_up.connect(on_button_up)
	
	modulate = Color.BLACK


func on_button_up() -> void:
	OS.shell_open(url)
