class_name ScoreBoard extends Control

@export var score_card : ScoreCard :
	set(val):
		if val and not val == score_card:
			score_card = val
@export var star_container: Container
@export var col_perfect : Label
@export var col_score : Label
@export var col_penalty : Label

var tween : Tween

@onready var stars_row : StarsRow
@onready var service_counter : ServiceCounter
@onready var btn_row : Control


func _ready():
	hide()
	btn_row = find_child('ButtonRow')
	if btn_row:
		var vbox: VBoxContainer = find_child('VBox*')
		btn_row.reparent(vbox)
	stars_row = find_child('Stars*')
	service_counter = get_tree().current_scene.find_child('ServiceCounter', true, false)
	if service_counter:
		service_counter.score_ready.connect(on_score_ready)


func _process(_delta):
	if score_card:
		col_perfect.text = str(score_card.perfect_orders)
		col_score.text = str(score_card.points)
		col_penalty.text = str(score_card.pentalty)


func display_stars():
	stars_row.rating = score_card.stars
	

func on_score_ready(updated_score_card: ScoreCard):
	score_card = updated_score_card
	tween = create_tween()
	tween.tween_callback(show).set_delay(1)
	display_stars()
