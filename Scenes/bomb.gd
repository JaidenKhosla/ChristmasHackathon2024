class_name BOMB extends GIFT

var is_exploding = false
var is_moving = true

func _ready() -> void:
	set_speed()

func _physics_process(delta: float) -> void:
	if is_moving and GameManager.isAlive: get_input(delta)

func explode(takeDmg = true):
	if is_exploding: return
	is_exploding = true
	is_moving = false
	if takeDmg: GameManager.HEALTH -=1
	AudioManager.playSound(AudioManager.SOUNDIDS.retroExplode)
	$AnimatedSprite.play("default")
	await $AnimatedSprite.animation_finished
	queue_free()
