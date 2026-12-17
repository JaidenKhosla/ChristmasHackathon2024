class_name BOX extends CharacterBody2D

var DIRECTION:= Vector2.DOWN
@export var SPEED := 400
@export var ACEL := 40.0


func _physics_process(delta: float) -> void:
	if GameManager.isAlive:
		if not is_on_floor():
			$BoxHit.monitoring = true
			$GiftBox.monitoring = false
		else:
			$GiftBox.monitoring = true
			$BoxHit.monitoring = false
			set_collision_layer_value(4,true)
		velocity = lerp(velocity, DIRECTION*SPEED*GameManager.multiplier, delta*ACEL)
		move_and_slide()

func _on_box_hit_body_entered(body: Node2D) -> void:
	if body is PLAYER:
		body.squish.emit()
		GameManager.die(AudioManager.SOUNDIDS.losingSFX,"TIP: Boxes are pretty heavy...")
	elif body is BOMB:
		body.explode(false)
	elif body is GIFT:
		body.delete(false)


func _on_gift_box_body_entered(body: Node2D) -> void:
	if body is BOMB:
		body.explode(false)
		queue_free()
	elif body is GIFT:
		body.delete()
