extends Node

var prevMultiTime := 0

signal multiply()

var TIME := 0.0:
	set(value):
		TIME = value
		if int(value) % 3 == 0.0 and value > 0 and int(value) != prevMultiTime: 
			prevMultiTime = int(value)
			multiply.emit()
		GUI.get_node("Time").text = "[center]%.1f[/center]" % TIME
@export var giftSPEED: float = 0.1
var initialTime = 0.0
@export var isAlive := false
@export var main: MAIN
@export var bombToGifts := 0.2
@export var heartToGifts := 0.05
@export var multiplier = 1.06

@export var plyr: PLAYER
@export var spawner: SPAWNER
var Hearts: Array[Node] 
var availableHearts: Array[Node]

@export var reloading = false

#so that it doesn't fuck up the animations
var firstSetter := 1

@onready var defaultValues = {
	"prevMultiTime" : prevMultiTime,
	"TIME" : TIME,
	"giftSPEED" : giftSPEED,
	"isAlive" : isAlive,
	"multiplier" : multiplier,
	"HEALTH" : HEALTH,
	"giftCaughtInWave" : 0,
}

@export var HEALTH: int = 3:
	set(value):
		if not reloading:
			if firstSetter == 1:
				firstSetter-=1
			elif value < HEALTH and value >= 0:
				for i in range(abs(HEALTH-clamp(value, 0,3))):
					var poppedHeart = availableHearts.pop_back()
					AudioManager.playSound(AudioManager.SOUNDIDS.healthLose)
					poppedHeart.play("default")
			elif value >= HEALTH and value <= Hearts.size():
				for i in range(abs(HEALTH-clamp(value, 0,3))):
					availableHearts.append(Hearts[availableHearts.size()])
					var newHeart = availableHearts[-1]
					newHeart.play_backwards("default")
			if value <= 0:
				die()
		HEALTH = clamp(value,0,3)
#In Total
@export var giftsCaught := 0:
	set(value):
		giftsCaught = value
@export var giftCaughtInWave := 0:
	set(value):
		giftCaughtInWave = value
		if giftCaughtInWave % 20 == 0 and giftCaughtInWave > 0: HEALTH+=1
		GUI.get_node("giftCount").text = "GIFTS: %d" % value

func _ready() -> void:
	initialTime = 0.0
	Hearts = GUI.get_node("Hearts").get_children()
	HEALTH = Hearts.size()
	availableHearts = Hearts.duplicate()
func _process(delta: float) -> void:
	if isAlive:
		TIME += delta
		
func reload():
	reloading = true
	for key in defaultValues:
		self[key] = defaultValues[key]
	availableHearts = Hearts.duplicate()
	reloading = false

func die(soundEffect: AudioManager.SOUNDIDS = AudioManager.SOUNDIDS.losingSFX, deathMSG: String = "TIP: Avoid losing gifts and NEVER touch any bombs... "):
	spawner.stopAnimation()
	isAlive = false
	GUI.setDeathMessage(deathMSG)
	AudioManager.killMusic()
	await AudioManager.playSound(soundEffect)
	var DeathStats: Control = GUI.get_node("DeathStats")
	DeathStats.visible = true
	DeathStats.get_node("Overlay2/Stats").text = "[center]You survived for %.2f seconds with %d gifts collected.[/center]" % [TIME, giftCaughtInWave]
	
