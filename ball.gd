extends CharacterBody2D

const start_speed := 1100.0
var speed := start_speed
var movedir = Vector2(-1,0.5).normalized() # vectr between -1 and 1

func _physics_process(delta: float) -> void:
	#report when collision occurs
	var collided := move_and_collide(movedir*speed*delta)
	if collided:
		#normal line (perpendicular) to surface
		var normal := collided.get_normal()
		#dot product and see if they are opposite direction to run bounce()
		# i did this to eliminate the issue with the ball taking the paddle with it
		if movedir.dot(normal) < 0.0:
			movedir = movedir.bounce(normal)
