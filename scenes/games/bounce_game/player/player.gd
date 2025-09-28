class_name Player
extends Node3D


@export var game: BounceGame
@export var score_label: Label 

@export var order: int
@export var is_ai := true

@onready var speed := 10
@onready var player_body: PlayerBody = $PlayerBody
@onready var death_zone: Area3D = $DeathZone

@onready var death_barrier: MeshInstance3D = $DeathBarrier
@onready var death_barrier_collision_shape: CollisionShape3D = $DeathBarrier/Area3D/CollisionShape3D


var score := 10 :
	set(value):
		score = value
		score_label.text = str(score)


func _ready():
	death_zone.body_entered.connect(_on_death_zone_body_entered)
	death_barrier.visible = false
	death_barrier_collision_shape.disabled = true


func _on_death_zone_body_entered(body):
	body.erase()
	game.balls.erase(body)
	#if not is_ai and score > 0:
	if score > 0:
		score -= 1
	
	if score == 0:
		death_barrier.visible = true
		death_barrier_collision_shape.set_deferred("disabled", false)
		
		if game.player_2.is_ai and game.player_3.is_ai and game.player_4.is_ai:
			get_tree().reload_current_scene()
		
