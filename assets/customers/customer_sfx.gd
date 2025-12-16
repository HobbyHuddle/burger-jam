class_name CustomerSFX extends AudioStreamPlayer2D

@export var sounds : Dictionary[String, AudioStream]


func play_sfx(mood, delay: float = 0):
	stream = sounds.get(mood)
	play(delay)
