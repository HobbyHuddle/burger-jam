class_name FinishedState extends PlayState


#func process(_delta: float) -> PlayState:
	#if not queue.current:
		#return
	#return null
