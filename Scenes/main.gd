class_name MAIN extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.reload()
	Transition.end()
	#get_tree().paused = true
	GameManager.main = self
	GUI.visible = true
	GUI.inTheGame = true
	GUI.reload()
	GameManager.isAlive = true
	AudioManager.playMusic(AudioManager.SOUNDIDS.JINGLEBELLS)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_floor_body_entered(body: Node2D) -> void:
	if body is GIFT: body.delete()

func add_child_to_drops(item: GIFT):
	$DROPS.add_child(item)

func add_child_to_boxes(item: BOX):
	$BOXES.add_child(item)
