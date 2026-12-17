extends Control

func _ready() -> void:
	GUI.hide()
	Transition.end()
	AudioManager.playMusic(AudioManager.SOUNDIDS.THEME)


func _on_quit_pressed() -> void:
	AudioManager.playSound(AudioManager.SOUNDIDS.mouseClick)
	get_tree().quit()


func _on_play_pressed() -> void:
	AudioManager.playSound(AudioManager.SOUNDIDS.mouseClick)
	AudioManager.killMusic()
	await Transition.start()
	get_tree().change_scene_to_file("res://Scenes/Main.tscn")


func _on_imready_pressed() -> void:
	AudioManager.playSound(AudioManager.SOUNDIDS.mouseClick)
	$Info.hide()


func _on_info_pressed() -> void:
	AudioManager.playSound(AudioManager.SOUNDIDS.mouseClick)
	$Info.show()
