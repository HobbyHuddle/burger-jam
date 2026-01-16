class_name ScoreRow extends HBoxContainer


@export var row_name : String
@export var name_label : Label
@export var value_label : Label


func get_score(scores: Dictionary):
	value_label.text = str(scores.get(row_name, '0'))
	name_label.text = row_name


func update_score():
	pass
