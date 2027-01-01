class_name Board
extends CanvasLayer

signal life_lost
signal life_gained
signal score_increase

const BRICK_LAYOUT: Vector2i = Vector2i(10,6)
const BRICK_Y_OFFSET: int = 32
const PADDLE_START_POS: Vector2i = Vector2i(80, 260)
const POWERUP_CHANCE: float = 0.2

var paddle: Paddle
var brick_texture: int
var brick_speed: float = 0.6
var brick_spawn_counter: float

@onready var bricks: Node2D = $Bricks
@onready var balls: Node2D = $Balls
@onready var death_area: Area2D = $DeathArea
@onready var power_ups: Node2D = $PowerUps
@onready var explosions: Node2D = $Explosions


func _ready() -> void:
	paddle = preload("res://source/paddle/paddle.tscn").instantiate()
	paddle.extralife.connect(func(): life_gained.emit())
	paddle.multiball.connect(func(): multiball(false))
	paddle.hit.connect(_on_paddle_hit)
	
	add_child(paddle)
	setup_walls()
	setup_death()

func _physics_process(delta: float) -> void:
	brick_spawn_counter += delta
	if brick_spawn_counter > brick_speed * Brick.SIZE.y:
		brick_spawner(BRICK_Y_OFFSET)
		brick_spawn_counter = 0

#region setup
func setup_board():
	setup_bricks()
	setup_paddle()
	setup_ball()
	cleanup_powerups()
	cleanup_explosions()

func cleanup_powerups() -> void:
	for child in power_ups.get_children():
		child.queue_free()

func cleanup_explosions() -> void:
	for child in explosions.get_children():
		child.queue_free()

func brick_spawner(y_pos: float = 0) -> void:
	for x in range(0, BRICK_LAYOUT.x):
		var brick: Brick = preload("res://source/brick/Brick.tscn").instantiate()
		brick.position = Vector2(x * Brick.SIZE.x, y_pos)
		brick.points = 1
		brick.speed = brick_speed
		brick.got_hit.connect(_on_brick_hit)
		bricks.add_child(brick)
		brick.set_texture(brick_texture)
	
	brick_texture += 1
	if brick_texture > len(Brick.TEXTURES):
		brick_texture = 1


func setup_bricks() -> void:
	for brick in bricks.get_children():
		brick.queue_free()
	
	brick_spawn_counter = 0
	brick_texture = 1
	
	var brick_pos: Vector2i = Vector2i.ZERO
	brick_pos.y += BRICK_Y_OFFSET
	# this for is weird, take a look at it later
	for y in range(BRICK_LAYOUT.y -1, -1, -1):
		brick_pos.y = (y * Brick.SIZE.y) + BRICK_Y_OFFSET
		brick_spawner(brick_pos.y)


func setup_paddle() -> void:
	paddle.position = PADDLE_START_POS
	paddle.change_paddle_size()

func setup_walls() -> void:
	var left_wall: Wall = preload("res://source/walls/wall.tscn").instantiate()
	var right_wall: Wall = preload("res://source/walls/wall.tscn").instantiate()
	var ceiling: Wall = preload("res://source/walls/wall.tscn").instantiate()
	
	var window_size: Vector2i = get_viewport().get_visible_rect().size
	
	add_child(left_wall)
	add_child(right_wall)
	add_child(ceiling)
	
	left_wall.set_shape(Vector2i.ZERO, Vector2i(0, window_size.y))
	right_wall.set_shape(Vector2i(window_size.x, 0), window_size)
	ceiling.set_shape(Vector2i.ZERO, Vector2i(window_size.x, 0))

func setup_ball(on_hold: bool = true) -> void:
	for child in balls.get_children():
		child.queue_free()
	var ball: Ball = preload("res://source/ball/Ball.tscn").instantiate()
	config_ball(ball, on_hold)
	
func config_ball(new_ball: Ball, on_hold: bool) -> void:
	new_ball.global_position = paddle.ball_spawn.global_position
	new_ball.hold_position = paddle.ball_spawn
	new_ball.on_hold = on_hold
	balls.call_deferred("add_child", new_ball)

func setup_death() -> void:
	death_area.body_entered.connect(_on_death_area_entered)

func reset_ball() -> void:
	call_deferred("setup_paddle")
	call_deferred("setup_ball")
#endregion setuph

func multiball(on_hold: bool = true) -> void:
	var new_ball = preload("res://source/ball/Ball.tscn").instantiate()
	config_ball(new_ball, on_hold)

func space_pressed() -> void:
	for ball: Ball in balls.get_children():
		if ball.on_hold:
			ball.on_hold = false

func _on_paddle_hit(explosion: Explosion) -> void:
	explosions.call_deferred("add_child", explosion)
	life_lost.emit()

func _on_brick_hit(hit_brick: Brick) -> void:
	if randf() < POWERUP_CHANCE:
		var powerup: PowerUp = preload("res://source/Powerups/Powerup.tscn").instantiate()
		powerup.global_position = hit_brick.global_position
		power_ups.call_deferred("add_child", powerup)
	
	score_increase.emit(hit_brick.points)
	
	hit_brick.queue_free()

func _on_death_area_entered(body) -> void:
	if body is Ball:
		body.dead = true
		for remaining_ball: Ball in balls.get_children():
			if not remaining_ball.dead:
				return
		life_lost.emit()
	elif body is Brick:
		body.queue_free()
