extends Node2D

@onready var ball = $Ball
@onready var detc1 = $Detector1_L
@onready var detc2 = $Detector2_R
@onready var timer = $StartDelay

const game_area = Vector2(1280, 720)

func _ready() -> void:
	reset_game()
	
	detc1.ball_out.connect(detect_ballout)
	detc2.ball_out.connect(detect_ballout)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Quit"):
		get_tree().quit()
	if Input.is_action_just_pressed("Reset"):
		get_tree().reload_current_scene()

func reset_game():
	reset_round()

func reset_round():
	var reset_pos = game_area / 2
	ball.reset(reset_pos)
	timer.start()
	await timer.timeout
	ball.can_move = true

func detect_ballout(_detector_type):
	reset_round()
	
