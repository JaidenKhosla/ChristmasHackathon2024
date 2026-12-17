extends CanvasLayer

func start():
	var tween = create_tween()
	tween.tween_property($ColorRect, "color:a", 1, 1)
	await tween.finished
	return true
	
func end():
	var tween = create_tween()
	tween.tween_property($ColorRect, "color:a", 0.01, 1)
	await tween.finished
	return true
