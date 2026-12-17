class_name GIFT extends CharacterBody2D

var SCORE = 1
var SPEED := 0.1
var ACCEL = 20
var GRAVITY = ProjectSettings.get_setting("physics/2d/default_gravity")
var DIRECTION = Vector2.DOWN
var DB = true


func _ready() -> void:
	var GIFTS = DirAccess.open("res://Assets/Images/Gifts/").get_files()
	$Sprite2D.texture = load("res://Assets/Images/Gifts/%s" % GIFTS[int(randf_range(0,GIFTS.size()))].replace(".import",""))
	set_speed()

func _physics_process(delta: float) -> void:
	if GameManager.isAlive:
		get_input(delta)

func set_speed():
		SPEED = randf_range(SPEED*GameManager.multiplier,SPEED*3*GameManager.multiplier)

func get_input(delta):
	velocity = lerp(velocity, DIRECTION*GRAVITY*SPEED, delta*ACCEL)
	move_and_slide()

func delete(takeDmg = true):
	if not DB: return
	DB = false
	if self is not BOMB and self is not HEART and takeDmg: GameManager.HEALTH -=1
	queue_free()
