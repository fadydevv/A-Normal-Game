extends CharacterBody2D

const start_speed := 1100.0
var speed := start_speed
var movedir = Vector2(-1,0.5).normalized()

func _physics_process(delta: float) -> void:
	var collided := move_and_collide(movedir*speed*delta)
	if collided:
		var normal := collided.get_normal()
		if movedir.dot(normal) < 0.0:
			movedir = movedir.bounce(normal)
