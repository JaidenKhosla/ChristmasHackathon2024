extends CanvasLayer

@export var inTheGame = false
var isPaused = false

func reload():
	$DeathStats.hide()
	$PauseScreen.hide()
	for i in $Hearts.get_children():
		i.frame = 0
func pause():
	get_tree().paused = true
	isPaused = true
	$PauseScreen.show()
	
func unpause():
	get_tree().paused = false
	AudioManager.playSound(AudioManager.SOUNDIDS.mouseClick)
	isPaused = false
	$PauseScreen.hide()


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("togglePause"):
		if isPaused: unpause()
		else: pause()

func _on_quit_pressed() -> void:
	AudioManager.playSound(AudioManager.SOUNDIDS.mouseClick)
	get_tree().quit()


func _on_lobby_pressed() -> void:
	AudioManager.playSound(AudioManager.SOUNDIDS.mouseClick)
	unpause()
	GameManager.isAlive = false
	await Transition.start()
	GameManager.reload()
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")


func _on_redo_pressed() -> void:
	AudioManager.playSound(AudioManager.SOUNDIDS.mouseClick)
	await Transition.start()
	GameManager.reload()
	GameManager.main.get_tree().reload_current_scene()

func setDeathMessage(x: String) -> void:
	$DeathStats/Overlay2/DeathMessage.text = "[center]%s[/center]" % x
