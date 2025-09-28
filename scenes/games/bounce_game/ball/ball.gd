class_name Ball
extends CharacterBody3D

@onready var mesh_instance: MeshInstance3D = $MeshInstance3D
@onready var collider: CollisionShape3D = $CollisionShape3D

var radius := 0.25
var speed := 5


func _physics_process(delta: float) -> void:
	var collision := move_and_collide(velocity * delta)
	if collision:
		var n := collision.get_normal()
		var new_velocity := velocity - 2 * velocity.dot(n) * n
		new_velocity = new_velocity.normalized() * speed
		velocity = velocity - 2 * velocity.dot(n) * n
		translate(n * collision.get_travel().length() * 1.1)
		set_deferred("velocity", new_velocity)


func erase():
	var tween := get_tree().create_tween()
	tween.tween_property(mesh_instance, "material_override:albedo_color:a", 0.0, 0.5)
	tween.tween_callback(queue_free)
