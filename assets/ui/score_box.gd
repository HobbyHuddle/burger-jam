class_name ScoreBox extends VBoxContainer

@export var container : MarginContainer
@export var rows : Array[HBoxContainer]
var scores : Dictionary


func _process(_delta):
	if rows:
		for row in rows:
			row.get_score(scores)


func _on_game_level_score_updated(stats):
	scores = stats
	#show()
	container.show()


func _on_game_level_level_reset():
	container.hide()
