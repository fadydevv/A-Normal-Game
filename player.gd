extends CharacterBody2D

@export var player_type : int
@onready var coll_shape : CollisionShape2D = $Shape_collision

static var active_player := 1

var up_in := "Up"
var down_in := "Down"

const max_velocity : float = 1000.0
var acceleration : float = 1000.0
var slippery : float = acceleration * 50
var start_x : float

func _ready() -> void:
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	start_x = position.x
	if player_type == 2:
		up_in += "_2"
		down_in += "_2"

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("Player2"):
		active_player = 2
	elif Input.is_action_just_pressed("Player1"):
		active_player = 1
		
	var inputdir := 0.0
	if active_player == player_type:
		inputdir = Input.get_axis(up_in, down_in)
	velocity.x = 0.0
	velocity.y += inputdir * acceleration * delta
	velocity.y = clampf(velocity.y, -max_velocity, max_velocity)
	if inputdir == 0.0:
		velocity.y = move_toward(velocity.y, 0.0, slippery * delta)
	move_and_slide()
	position.x = start_x

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Ball:
		body.bounce_paddle(global_position.y, coll_shape.shape.size.y)
