class_name SFXPlayer extends AudioStreamPlayer2D


func play_sfx(sound: AudioStream, from: float = 0.0):
	stream = sound
	play(from)
