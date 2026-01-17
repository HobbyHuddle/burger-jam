class_name MenuIconButton extends Button

@export var btn_icon : Texture2D
@export var btn_texture : Texture2D

@onready var texture_rect : TextureRect = $TextureRect


func _process(_delta:float):
	if btn_icon:
		if not btn_icon == texture_rect.texture:
			texture_rect.texture = btn_icon
