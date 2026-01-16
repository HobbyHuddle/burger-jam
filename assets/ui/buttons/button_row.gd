extends HBoxContainer

@export_file('*.tscn') var links : Array[String]
@export var menu_btn : PackedScene


#func _ready():
	#for link in links:
		#var btn : MenuIconButton = menu_btn.instantiate()
		#btn.pressed.connect(goto.bind(link))
		#add_child(btn)


func goto(scene):
	get_tree().change_scene_to_file(scene)


func _on_home_button_pressed():
	get_tree().change_scene_to_file("res://assets/levels/title_scene.tscn")


func _on_next_button_pressed():
	get_tree().change_scene_to_file("res://assets/restaurant/restaurant.tscn")
