extends CharacterBody2D
class_name Ball

@export var speedinc_bounce = 50

const start_speed := 500.0
var speed := start_speed
var movedir = Vector2(-1,0.5).normalized() # vectr between -1 and 1
var can_move := false

func _physics_process(delta: float) -> void:
	if !can_move: return
	#report when collision occurs
	var collided := move_and_collide(movedir*speed*delta)
	if collided:
		#normal line (perpendicular) to surface
		var normal := collided.get_normal()
		#dot product and see if they are opposite direction to run bounce()
		if movedir.dot(normal) < 0.0:
			movedir = movedir.bounce(normal)
		
func bounce_paddle(paddle_y, paddle_height):
	# outputs a value between -1 and 1 where -1 is the top of the paddle
	var newdir_y = (global_position.y - paddle_y) / (paddle_height/2)
	movedir.y = newdir_y
	movedir.x *= -1 #flip x direction
	speed += speedinc_bounce
	
func reset(reset_pos):
	global_position = reset_pos
	speed = start_speed
	movedir.x = [-1, 1].pick_random()
	#pick a rand float and multiply it by -ve or +ve
	movedir.y = randf() * [-1, 1].pick_random()
	can_move = false
