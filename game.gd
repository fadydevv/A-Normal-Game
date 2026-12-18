extends Node2D

@onready var ball = $Ball
@onready var detc1 = $Detector1_L
@onready var detc2 = $Detector2_R
@onready var timer = $StartDelay
@onready var score_disp = $CanvasLayer/Score_disp

const game_area = Vector2(1280, 720)
var score := Vector2i.ZERO
@export var finaL_score = 11

func _ready() -> void:
	detc1.ball_out.connect(detect_ballout)
	detc2.ball_out.connect(detect_ballout)
	# regenerates seed for every run
	randomize()
	reset_game()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Quit"):
		get_tree().quit()
	if Input.is_action_just_pressed("Reset"):
		get_tree().reload_current_scene()

func reset_game():
	score = Vector2i.ZERO
	score_disp.reset_score()
	reset_round()

func reset_round():
	var reset_pos = game_area / 2
	ball.reset(reset_pos)
	timer.start()
	await timer.timeout
	ball.can_move = true

func detect_ballout(detector_type):
	if detector_type == 1: #right scored
		score.y += 1
	elif detector_type == 2: #left scored
		score.x += 1
	score_disp.set_score(score)
	if score.x >= finaL_score or score.y >= finaL_score:
		if score.x >= finaL_score: #left wins
			print("Left player wins!")
		elif score.y >= finaL_score: #right wins
			print("Right player wins!")
		reset_game()
	reset_round()
	
