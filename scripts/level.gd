extends Node

# GRAVIBALL — Level manager
# Détecte les collisions (spikes) et l'arrivée à la sortie

signal player_died
signal player_won
signal score_updated(score: int)

var score: int = 0
var time_alive: float = 0.0

@onready var ball: CharacterBody2D = $Ball
@onready var exit_area: Area2D = $Exit
@onready var score_label: Label = get_tree().root.get_node("Main/HUD/ScoreLabel")

func _ready() -> void:
	ball.died.connect(_on_ball_died)
	ball.reached_exit.connect(_on_ball_won)
	exit_area.body_entered.connect(_on_exit_body_entered)

func _process(delta: float) -> void:
	time_alive += delta
	# Score = temps survécu * 10 (1 point par 0.1s)
	score = int(time_alive * 10)
	score_label.text = "Score: %d" % score

func _on_ball_died() -> void:
	# Reset du score, on recommence
	time_alive = 0.0
	score = 0

func _on_ball_won() -> void:
	# Bonus de victoire
	score += 500
	score_label.text = "Score: %d - VAINQUEUR !" % score
	player_won.emit()

func _on_exit_body_entered(body: Node2D) -> void:
	if body == ball:
		ball.win()