class_name ChatBoard extends Control
## A UI device for displaying customer feedback, comments and narrative content.

@export var story : Story
@export var is_active : bool = true

@export_category('Chat Bubbles')
@export var narrator : Sprite2D
@export var chat : TextureRect

var text : Array[String]
var current : String
