class_name HEART extends GIFT


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_speed()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameManager.isAlive: get_input(delta)


func heal():
	if not DB: return
	DB = false
	GameManager.HEALTH +=1
	queue_free()
