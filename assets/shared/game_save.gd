class_name GameSave extends Resource

@export var name : String
@export var date : String
@export var level : Level = load('res://assets/levels/resources/1.tres')
@export var stage : int
@export var score : int


func save():
	var path = 'user://save_%s.tres' % level.name
	var success = ResourceSaver.save(self, path)
	if success:
		print_debug('Saved game to: ', path)
	else:
		push_error('Could not save game to ', path)


func is_loaded():
	return name and date and level
