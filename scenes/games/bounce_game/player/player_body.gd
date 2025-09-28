class_name PlayerBody
extends CharacterBody3D


@export var player: Player


func _physics_process(delta):
	if player.is_ai:
		_ai_physics_process(delta)
	else:
		_not_ai_physics_process(delta)
	
	
func _ai_physics_process(delta):
	var best_time := INF
	var best_target_x := global_position.x
	var best_target_z := global_position.z
	var motion: Vector3
	
	match player.order: 
		0:
			for ball in player.game.balls:
				var vz = ball.velocity.z
				if vz > 0:
					var dz = (global_position - ball.global_position).z
					var t = dz / vz
					if t > 0 and t < best_time:
						best_time = t
						best_target_x = ball.global_position.x + ball.velocity.x * t

			var dir_x = best_target_x - global_position.x
			var move_x = clamp(dir_x, -1, 1) * player.speed * delta
			motion = Vector3(move_x, 0, 0)
			
		1:
			for ball in player.game.balls:
				var vz = ball.velocity.z
				if vz < 0:
					var dz = (global_position - ball.global_position).z
					var t = dz / vz
					if t > 0 and t < best_time:
						best_time = t
						best_target_x = ball.global_position.x + ball.velocity.x * t

			var dir_x = best_target_x - global_position.x
			var move_x = clamp(dir_x, -1, 1) * player.speed * delta
			motion = Vector3(move_x, 0, 0)
			
		2:
			for ball in player.game.balls:
				var vx = ball.velocity.x
				if vx < 0:
					var dx = (global_position - ball.global_position).x
					var t = dx / vx
					if t > 0 and t < best_time:
						best_time = t
						best_target_z = ball.global_position.z + ball.velocity.z * t

			var dir_z = best_target_z - global_position.z
			var move_z = clamp(dir_z, -1, 1) * player.speed * delta
			motion = Vector3(0, 0, move_z)
			
		3:
			for ball in player.game.balls:
				var vx = ball.velocity.x
				if vx > 0:
					var dx = (global_position - ball.global_position).x
					var t = dx / vx
					if t > 0 and t < best_time:
						best_time = t
						best_target_z = ball.global_position.z + ball.velocity.z * t

			var dir_z = best_target_z - global_position.z
			var move_z = clamp(dir_z, -1, 1) * player.speed * delta
			motion = Vector3(0, 0, move_z)
	
	var col = move_and_collide(motion)
	if col:
		pass


func _not_ai_physics_process(delta: float) -> void:
	var input_dir: Vector2
	if player.order == 0:
		input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	var input: Array[bool]
	if player.order == 0:
		input = player.game.player_1_input
	elif player.order == 1:
		input = player.game.player_2_input
	elif player.order == 2:
		input = player.game.player_3_input
	elif player.order == 3:
		input = player.game.player_4_input
		
	if input[0] and input[1]:
		input_dir.x = 0
	elif input[0]:
		input_dir.x = -1
	elif input[1]:
		input_dir.x = 1
	var direction := (global_transform.basis * Vector3(input_dir.x, 0, 0)).normalized()
	if direction:
		velocity.x = direction.x * player.speed
		velocity.z = direction.z * player.speed
	else:
		velocity.x = move_toward(velocity.x, 0, player.speed)
		velocity.z = move_toward(velocity.z, 0, player.speed)

	move_and_slide()
