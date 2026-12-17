extends Node

var currentSong : AudioStreamPlayer2D

enum SOUNDIDS{
	giftCollecting = 0,
	retroExplode = 1,
	healthLose = 2,
	retroCoin = 3,
	heavyIsDead = 4,
	losingSFX = 5,
	footstep = 6,
	jump = 7,
	JINGLEBELLS = 8,
	THEME = 9,
	mouseClick = 10,
	scream = 11,
}

var sounds = [
	preload("res://Assets/SFX/GiftCollecting.wav"),
	preload("res://Assets/SFX/RetroExplode.mp3"), 
	preload("res://Assets/SFX/HealthLose.mp3"), 
	preload("res://Assets/SFX/RetroCoin.mp3"),
	preload("res://Assets/SFX/heavyIsDead.mp3"),
	preload("res://Assets/SFX/LoseSfx.wav"),
	preload("res://Assets/SFX/footstep.wav"),
	preload("res://Assets/SFX/jump.wav"),
	preload('res://Assets/SFX/Music/JingleBells.mp3'),
	preload("res://Assets/SFX/Music/8BitChristmas.mp3"),
	preload("res://Assets/SFX/mouseClick.mp3"),
	preload("res://Assets/SFX/scream.wav")
	]

func playSound(id: SOUNDIDS):
	var newAudioStream = AudioStreamPlayer2D.new()
	var stats = {stream = sounds[id], name = str(id), volume_db = 0.8}
	for i in stats.keys(): newAudioStream[i] = stats[i]
	add_child(newAudioStream)
	newAudioStream.play()
	newAudioStream.connect("finished", func():
		newAudioStream.queue_free()
		)
	return newAudioStream.finished
	
func playMusic(id: SOUNDIDS) -> AudioStreamPlayer2D:
	if currentSong != null: 
		currentSong.stop()
		currentSong.queue_free()
		currentSong = null
	currentSong =AudioStreamPlayer2D.new()
	var stats = {stream = sounds[id], name = str(id), volume_db = -10}
	for i in stats.keys(): currentSong[i] = stats[i]
	add_child(currentSong)
	currentSong.play()
	return currentSong
	
func killMusic() -> void:
	if currentSong != null and is_instance_valid(currentSong):
		currentSong.queue_free()
