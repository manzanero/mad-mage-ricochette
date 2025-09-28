class_name BounceGame
extends Node


@export var ball_scene: PackedScene
@export var initial_speed: float = 5
@export var spawn_count: int = 100

@export var player_1: Player
@export var player_2: Player
@export var player_3: Player
@export var player_4: Player


const BALL = preload("res://scenes/games/bounce_game/ball/ball.tscn")

@onready var ball_spawner_timer: Timer = $BallSpawnerTimer

@onready var spawn_point: Marker3D = %SpawnPoint
@onready var balls_parent: Node = $Balls
@onready var score_label: Label = $UI/ScoreLabel
@onready var retry_button: Button = $UI/RetryButton
@onready var player_1_button_left: TextureButton = $UI/Player1ButtonLeft
@onready var player_1_button_rigth: TextureButton = $UI/Player1ButtonRight
@onready var player_2_button_left: TextureButton = $UI/Player2ButtonLeft
@onready var player_2_button_rigth: TextureButton = $UI/Player2ButtonRight
@onready var player_3_button_left: TextureButton = $UI/Player3ButtonLeft
@onready var player_3_button_rigth: TextureButton = $UI/Player3ButtonRight
@onready var player_4_button_left: TextureButton = $UI/Player4ButtonLeft
@onready var player_4_button_rigth: TextureButton = $UI/Player4ButtonRight
@onready var _3: Label = $"UI/3"
@onready var _2: Label = $"UI/2"
@onready var _1: Label = $"UI/1"

var player_1_input: Array[bool] = [false, false]
var player_2_input: Array[bool] = [false, false]
var player_3_input: Array[bool] = [false, false]
var player_4_input: Array[bool] = [false, false]
var balls: Array[Ball] = []
var score := 0 :
	set(value): 
		score = value
		score_label.text = str(value)


func _ready() -> void:
	score_label.visible = false
	player_1_button_left.button_down.connect(func (): player_1_button_left_pressed = true; player_1_button_rigth_pressed = false)
	player_1_button_rigth.button_down.connect(func (): player_1_button_rigth_pressed = true; player_1_button_left_pressed = false)
	player_1_button_left.button_up.connect(func (): player_1_button_left_pressed = false)
	player_1_button_rigth.button_up.connect(func (): player_1_button_rigth_pressed = false)
	player_2_button_left.button_down.connect(func (): player_2_button_left_pressed = true; player_2_button_rigth_pressed = false)
	player_2_button_rigth.button_down.connect(func (): player_2_button_rigth_pressed = true; player_2_button_left_pressed = false)
	player_2_button_left.button_up.connect(func (): player_2_button_left_pressed = false)
	player_2_button_rigth.button_up.connect(func (): player_2_button_rigth_pressed = false)
	player_3_button_left.button_down.connect(func (): player_3_button_left_pressed = true; player_3_button_rigth_pressed = false)
	player_3_button_rigth.button_down.connect(func (): player_3_button_rigth_pressed = true; player_3_button_left_pressed = false)
	player_3_button_left.button_up.connect(func (): player_3_button_left_pressed = false)
	player_3_button_rigth.button_up.connect(func (): player_3_button_rigth_pressed = false)
	player_4_button_left.button_down.connect(func (): player_4_button_left_pressed = true; player_4_button_rigth_pressed = false)
	player_4_button_rigth.button_down.connect(func (): player_4_button_rigth_pressed = true; player_4_button_left_pressed = false)
	player_4_button_left.button_up.connect(func (): player_4_button_left_pressed = false)
	player_4_button_rigth.button_up.connect(func (): player_4_button_rigth_pressed = false)
	ball_spawner_timer.timeout.connect(spawn_ball)
	
	retry_button.visible = false
	retry_button.pressed.connect(func ():
		get_tree().reload_current_scene()
	)
	
	_3.visible = false
	_2.visible = false
	_1.visible = false
	
	get_tree().create_timer(1).timeout.connect(func (): 
		_3.visible = true
	)
	get_tree().create_timer(2).timeout.connect(func (): 
		_3.visible = false
		_2.visible = true
	)
	get_tree().create_timer(3).timeout.connect(func (): 
		_2.visible = false
		_1.visible = true
	)
	get_tree().create_timer(4).timeout.connect(func (): 
		_1.visible = false
	)
	get_tree().create_timer(4).timeout.connect(func (): ball_spawner_timer.start())
	
	
#func ball_spawner():
	#for i in range(spawn_count):
		#spawn_ball()
		#await get_tree().create_timer(1.0).timeout


var player_1_button_left_pressed := false
var player_1_button_rigth_pressed := false
var player_2_button_left_pressed := false
var player_2_button_rigth_pressed := false
var player_3_button_left_pressed := false
var player_3_button_rigth_pressed := false
var player_4_button_left_pressed := false
var player_4_button_rigth_pressed := false

func _process(delta: float) -> void:
	player_1_input = [player_1_button_left_pressed, player_1_button_rigth_pressed]
	player_2_input = [player_2_button_left_pressed, player_2_button_rigth_pressed]
	player_3_input = [player_3_button_left_pressed, player_3_button_rigth_pressed]
	player_4_input = [player_4_button_left_pressed, player_4_button_rigth_pressed]
	
	if player_1.score + player_2.score + player_3.score == 0:
		end(player_4)
	if player_2.score + player_3.score + player_4.score == 0:
		end(player_1)
	if player_1.score + player_3.score + player_4.score == 0:
		end(player_2)
	if player_1.score + player_2.score + player_4.score == 0:
		end(player_3)


func end(player: Player):
	for ball in balls:
		balls.erase(ball)
		ball.queue_free()
		
	score_label.visible = true
	score_label.text = "Player %s wins" % (player.order + 1)
	
	retry_button.visible = true
	

func spawn_ball() -> void:
	var ball = BALL.instantiate()
	balls_parent.add_child(ball)
	balls.append(ball)
	
	ball.position = spawn_point.position 
	var dir = Vector3(randf_range(-1.0, 1.0), 0, randf_range(-1.0, 1.0)).normalized()
	ball.velocity = dir * initial_speed
	
	
func _physics_process(delta):
	var n = balls.size()
	for i in range(n):
		for j in range(i + 1, n):
			var a = balls[i]
			var b = balls[j]
			_check_and_resolve(a, b)


func _check_and_resolve(a, b):
	var r_sum = a.radius + b.radius
	var delta_pos = b.global_transform.origin - a.global_transform.origin
	if delta_pos.length() < r_sum:
		_resolve_sphere_collision(a, b)


func _resolve_sphere_collision(a: Ball, b: Ball):
	var n := a.position.direction_to(b.position)
	var v1 := a.velocity.dot(n)
	var v2 := b.velocity.dot(n)
	a.velocity += (v2 - v1) * n
	b.velocity += (v1 - v2) * n
	a.velocity = a.velocity.normalized() * 5
	b.velocity = b.velocity.normalized() * 5
	var middle_position := (a.position + b.position) / 2.0
	a.position = middle_position - n * a.radius
	b.position = middle_position + n * b.radius
	a.position.y = a.radius
	b.position.y = b.radius
