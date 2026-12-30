class_name Brick
extends AnimatableBody2D

signal got_hit

const SIZE: Vector2i = Vector2i(16,8)
const TEXTURES: Dictionary[int,Texture2D] = {
	1: preload("res://assets/bricks/brick01.png"),
	2: preload("res://assets/bricks/brick02.png"),
	3: preload("res://assets/bricks/brick03.png"),
	4: preload("res://assets/bricks/brick04.png"),
	5: preload("res://assets/bricks/brick05.png"),
	6: preload("res://assets/bricks/brick06.png")
}

var points: int = 0
var move_counter: float = 0
var speed: float

@onready var brick_sprite: Sprite2D = $BrickSprite


func _physics_process(delta: float) -> void:
	move_counter += delta
	if move_counter >= speed:
		position.y += 1
		move_counter -= speed


func hit() -> void:
	got_hit.emit(self)

func set_texture(texture: int) -> void:
	assert(texture in TEXTURES, "Invalid texture")
	brick_sprite.texture = TEXTURES[texture]
