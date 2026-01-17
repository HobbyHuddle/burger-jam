class_name ChatBubble extends TextureRect


@export var label : Label
var text : String


func _process(_delta):
	label.text = text
