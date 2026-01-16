class_name ScoreBox extends VBoxContainer

@export var container : Control
@export var rows : Array[Container]
var scores : Dictionary
var score_card : ScoreCard
var tween : Tween


func _process(_delta):
	if rows:
		for row in rows:
			row.get_score(scores)


func _on_game_level_score_updated(stats):
	scores = stats
	tween = create_tween()
	tween.tween_callback(container.show).set_delay(1)
	#container.show()


func _on_game_level_level_reset():
	scores = {}
	container.hide()
