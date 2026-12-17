class_name SPAWNER extends CharacterBody2D

var DISTANCE := 2274.0
@export var SPEED := 10.0:
	set(value):
		SPEED = value
		interval/=GameManager.multiplier
@export var ACCEL := 1.0
var DIRECTION = Vector2.RIGHT

@onready var interval: float = 2.0:
	set(value):
		interval = value
		$Firerate.wait_time = value
		$Firerate.start(interval)

var GIFT := preload("res://Scenes/gift.tscn")
var BOMB := preload("res://Scenes/bomb.tscn")
var HEART:= preload("res://Scenes/HEART.tscn")
var BOX := preload("res://Scenes/box.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.multiply.connect(func():
		SPEED *= GameManager.multiplier
		)
	GameManager.spawner = self


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameManager.isAlive:
		velocity = lerp(velocity, DIRECTION*SPEED, delta*ACCEL)
		var Collision = move_and_collide(velocity)
		if Collision and Collision.get_collider():
			velocity = Vector2.ZERO
			DIRECTION *= -1
	

func _on_firerate_timeout() -> void:
	if not GameManager.isAlive: return
	var randomChoice = randf_range(1,101)
	if randomChoice <= 20.25:
		var newBox : BOX = BOX.instantiate()
		newBox.global_position = $DropPos.get_children()[int(randf_range(0,$DropPos.get_child_count()-1))].global_position
		GameManager.main.add_child_to_boxes(newBox)
	else:
		var randomNumber = randf()
		var newGift
		if randomNumber <= GameManager.heartToGifts:
			newGift = HEART.instantiate()
		elif randomNumber <= GameManager.bombToGifts:
			#Spawn Bomb
			newGift = BOMB.instantiate()
		else:
			#Spawn Gift
			newGift = GIFT.instantiate()
		newGift.global_position = $DropPos.get_children()[int(randf_range(0,$DropPos.get_child_count()-1))].global_position		
		GameManager.main.add_child_to_drops(newGift)
		$Firerate.start(interval)


func _on_kill_box_body_entered(body: Node2D) -> void:
	if body is PLAYER:
		GameManager.die(AudioManager.SOUNDIDS.scream, "TIP: Don't crash into Santa's sleigh! I heard that guy is ruthless...")
		body.kill.emit()

func stopAnimation():
	$Sprite2D.stop()
