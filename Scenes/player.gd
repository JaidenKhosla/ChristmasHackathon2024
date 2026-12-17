class_name PLAYER extends CharacterBody2D

var UP_DIRECTION := Vector2.UP

signal kill
signal squish

@export var SPEED := 1600.0

var prevBody
var secsSinceLastSFX := 0.0
@export var jump_strength = -2500.0
@export var maximum_jumps = 1
@export var gravity := 4500.0

var is_running: bool
var inputs_timetable = {}
var jumps_made := 0
func _ready() -> void: 
	GameManager.plyr = self

func _process(delta: float) -> void:
	inputs_timetable["RIGHT"] = (inputs_timetable.get_or_add("RIGHT", 0.0) + delta) if Input.is_action_pressed("RIGHT") else 0.0
	inputs_timetable["LEFT"] = (inputs_timetable.get_or_add("LEFT", 0.0) + delta) if Input.is_action_pressed("LEFT") else 0.0

func _physics_process(delta: float) -> void:
	if GameManager.isAlive:
		var horizontal_direction = (
			Input.get_action_strength("RIGHT") -
			Input.get_action_strength("LEFT")
		)	
		
		if horizontal_direction == 0 and inputs_timetable.values().reduce(func(a,b): return a+b, 0.0) != 0:
			horizontal_direction = 1 if inputs_timetable["RIGHT"] < inputs_timetable["LEFT"] else -1
		
		if horizontal_direction > 0: $Body.scale.x = 1
		elif horizontal_direction < 0: $Body.scale.x = -1
		
		velocity.x = horizontal_direction * SPEED
		velocity.y += gravity * delta
		
		var is_falling := velocity.y > 0.0 and not is_on_floor()
		
		var VerticalStrength = Input.get_action_strength("JUMP") - Input.get_action_strength("CROUCH")
		
		var is_jumping := Input.is_action_pressed("JUMP") and is_on_floor()
		var is_crouching :=Input.is_action_pressed("CROUCH") and is_falling
		#var is_jump_cancelled := Input.is_action_just_pressed("JUMP") and velocity.y < 0.0
		var is_idling := is_on_floor() and is_zero_approx(velocity.x)
		is_running = is_on_floor() and not is_zero_approx(velocity.x)# and jumps_made < maximum_jumps
		
		if is_jumping:
			jumps_made += 1
			AudioManager.playSound(AudioManager.SOUNDIDS.jump)
		
			velocity.y = jump_strength
		elif is_crouching:
			velocity.y = gravity
		elif is_running or is_idling and not is_falling:
			jumps_made = 0
		
		if is_jumping:
			$Body/Sprite2D.play("Jumping")
		elif is_running:
			$Body/Sprite2D.play("Walking")
		elif is_idling:
			$Body/Sprite2D.play("Idle")

		move_and_slide()
		secsSinceLastSFX += delta
func _on_head_body_entered(body: Node2D) -> void:
	if body == prevBody: return
	if body is HEART:
		body.heal()
		AudioManager.playSound(AudioManager.SOUNDIDS.retroCoin)
	elif body is BOMB:
		body.explode()
	elif body is GIFT:
		#GameManager.giftsCaught+=1
		GameManager.giftCaughtInWave +=1
		AudioManager.playSound(AudioManager.SOUNDIDS.giftCollecting)
		body.queue_free()
	prevBody = body


func _on_walking_timer_timeout() -> void:
	if is_running and GameManager.isAlive:
		AudioManager.playSound(AudioManager.SOUNDIDS.footstep)


func _on_kill() -> void:
	$Body/Sprite2D.play("dead")


func _on_squish() -> void:
	$Body/Sprite2D.play("squished")
