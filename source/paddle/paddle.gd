class_name Paddle
extends CharacterBody2D

signal extralife
signal multiball
signal hit

const SIDE_X: int = 4
const MID_X: int = 8
const HEIGHT: int = 6
const SPEED: int = 200
const BALL_Y_OFFSET: int = -6
const BASE_PADDLE_SIZE: int = 5
const INVULN_DURATION: float = 2

var invulnerable: bool = false:
	set(value):
		if value:
			invulnerable_timer.start()
		invulnerable = value
		paddle_left.material.set_shader_parameter("enabled", value)
		paddle_mid.material.set_shader_parameter("enabled", value)
		paddle_right.material.set_shader_parameter("enabled", value)

var width: float:
		get:
			return paddle_mid.texture.get_size().x * paddle_mid.scale.x + SIDE_X * 2.0

@onready var paddle_left: Sprite2D = $PaddleLeft
@onready var paddle_mid: Sprite2D = $PaddleMid
@onready var paddle_right: Sprite2D = $PaddleRight
@onready var central_collision: CollisionShape2D = $CentralCollision
@onready var left_collision: CollisionShape2D = $LeftCollision
@onready var right_collision: CollisionShape2D = $RightCollision
@onready var ball_spawn: Marker2D = $BallSpawn
@onready var area: Area2D = $Area
@onready var drag_controller: DragController = $DragController
@onready var invulnerable_timer: Timer = $InvulnerableTimer


func _ready() -> void:
	area.area_entered.connect(_on_area_enterd)
	area.body_entered.connect(_on_body_entered)
	change_paddle_size()
	
	invulnerable_timer.wait_time = INVULN_DURATION
	invulnerable_timer.timeout.connect(func(): invulnerable = false)

func _physics_process(_delta: float) -> void:
	if drag_controller.dragging:
		velocity.x = SPEED * drag_controller.direction
	elif Input.is_action_pressed("left"):
		velocity.x = SPEED * -1
	elif Input.is_action_pressed("right"):
		velocity.x = SPEED
	else:
		velocity.x = 0
	velocity.y = 0
	move_and_slide()

func align_paddle() -> void:
	# reset all vertical positions
	paddle_left.position.y = 0
	paddle_mid.position.y = 0
	paddle_right.position.y = 0

	# calculate the horizontal position of each piece based on the scale of the center piece
	@warning_ignore("integer_division")
	@warning_ignore("narrowing_conversion")
	var half_mid_paddle: int = (MID_X * paddle_mid.scale.x) / 2
	paddle_left.position.x = (SIDE_X + half_mid_paddle) * -1
	paddle_mid.position.x = half_mid_paddle * -1
	paddle_right.position.x = half_mid_paddle
	
	# update the cntral collider to match the paddle
	var central_collider: RectangleShape2D = RectangleShape2D.new()
	central_collider.size = Vector2(paddle_mid.texture.get_size().x * paddle_mid.scale.x, HEIGHT)
	central_collision.shape = central_collider
	@warning_ignore("integer_division")
	central_collision.position.y = HEIGHT / 2
	
	# update the left collider to match the paddle
	var left_collider: CircleShape2D = CircleShape2D.new()
	@warning_ignore("integer_division")
	left_collider.radius = HEIGHT / 2
	left_collision.shape = left_collider
	@warning_ignore("integer_division")
	left_collision.position.y = HEIGHT / 2
	left_collision.position.x = (central_collider.size.x / 2) * -1
	
	# yes, this and the block above should be a function
	var right_collider: CircleShape2D = CircleShape2D.new()
	@warning_ignore("integer_division")
	right_collider.radius = HEIGHT / 2
	right_collision.shape = right_collider
	@warning_ignore("integer_division")
	right_collision.position.y = HEIGHT / 2
	right_collision.position.x = central_collider.size.x / 2
	
	# update the ball spawn marker
	ball_spawn.position.y = BALL_Y_OFFSET
	ball_spawn.position.x = (paddle_right.position.x + SIDE_X) / 2


func change_paddle_size() -> void:
	paddle_mid.scale.x = BASE_PADDLE_SIZE
	align_paddle()
	setup_area()
	drag_controller.custom_maximum_size = Vector2(width, HEIGHT)
	drag_controller.position.x = -width/2

func setup_area() -> void:
	for child in area.get_children():
		child.queue_free()
	area.add_child(right_collision.duplicate())
	area.add_child(central_collision.duplicate())
	area.add_child(left_collision.duplicate())

func _on_body_entered(foreign_body) -> void:
	if foreign_body is Brick and not invulnerable:
		invulnerable = true
		var explosion: Explosion = preload("res://source/explosion/explosion.tscn").instantiate()
		explosion.radius = width / 2 + 1
		explosion.position = global_position
		hit.emit(explosion)

func _on_area_enterd(foreign_area) -> void:
	if foreign_area is PowerUp:
		match foreign_area.powerup_type:
			PowerUp.MULTIBALL:
				on_multiball()
			PowerUp.EXTRALIFE:
				on_extralife()
		foreign_area.queue_free()

func on_multiball() -> void:
	multiball.emit()

func on_extralife() -> void:
	extralife.emit()
