class_name Explosion
extends Sprite2D

var speed: float = 0.5;
var radius: float = 20;
@onready var collision: CollisionShape2D = $Area/Collision
@onready var area: Area2D = $Area


func _ready() -> void:
	area.body_entered.connect(_on_body_entered)
	collision.shape.radius = 1;
	material.set_shader_parameter("radius", 1/texture.get_size().x)
	material.set_shader_parameter("thickness", 0.015)
	material.set_shader_parameter("color", Color("#fdfe89"))
	explode()

func _on_body_entered(foreign_body) -> void:
	if foreign_body is Brick:
		foreign_body.hit()

func explode() -> void:
	var tween: Tween = create_tween()
	tween.finished.connect(func(): queue_free())
	tween.set_parallel()
	tween.tween_property(material, "shader_parameter/radius", radius/texture.get_size().x, speed)
	tween.tween_property(collision.shape, "radius", radius, speed)
	tween.play()
