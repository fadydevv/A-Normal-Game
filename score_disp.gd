extends Control

@onready var score_l := $LeftScore
@onready var score_r := $RightScore

func set_score(score: Vector2i):
	score_l.text = str(score.x)
	score_r.text = str(score.y)

func reset_score():
	score_l.text = "0"
	score_r.text = "0"
