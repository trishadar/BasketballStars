
extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var holdingBall = false
var busyShooting = false
#var clickCount = 0
#var doubleClickLimit = 0.25
#var timeSinceLastClick = 0.0

@onready var anim = get_node("AnimationPlayer")

#func _process(delta: float) -> void:
	#if timeSinceLastClick < doubleClickLimit:
	#	timeSinceLastClick += delta
	#else:
	#	clickCount = 0

func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if GlobalData.canMove == true and GlobalData.watsonStunned == false:
		# Handle jump.
		if Input.is_action_just_pressed("ui_w") and is_on_floor():
			velocity.y = JUMP_VELOCITY
			if holdingBall == true:
				anim.play("fall")
			else:
				anim.play("fallNoBall")

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var direction := Input.get_axis("ui_a", "ui_d")
		if direction:
			
			# clickCount += 1
			#if clickCount == 2:
			#	print("double click detected")
			#	SPEED *= 2
			#timeSinceLastClick = 0.0
			
			velocity.x = direction * SPEED
			if velocity.y == 0:
				if holdingBall == true:
					anim.play("run")
				else:
					anim.play("runNoBall")
			GlobalData.watsonPositionX = position.x
			#SPEED /= 2
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			if velocity.y == 0:
				# Handle pump or block
				if Input.is_action_pressed("ui_s") and is_on_floor():
					if holdingBall == true:
						anim.play("pump")
						anim.seek(.3, true)
					else:
						anim.play("block")
						anim.seek(.2, true)
				elif Input.is_action_pressed("ui_b") and is_on_floor():
					if holdingBall == false and busyShooting == false:
						anim.play("steal")
				else:
					if holdingBall == true:
						anim.play("idle")
					else:
						anim.play("idleNoBall")
	if Input.is_action_pressed("ui_L") and is_on_floor() and GlobalData.garciaHoldingBall == false:
		var loc = abs(GlobalData.watsonPositionX - GlobalData.garciaPositionX)
		# print("loc: " + str(loc))
		if loc < 120:
			# print("playing watsonDizzy")
			anim.play("watsonDizzy")
	if velocity.y > 0:
		if holdingBall == true:
			anim.play("fall")
		else:
			anim.play("fallNoBall")
	else:
		if GlobalData.canMove == false:
			anim.play("idleNoBall")

	move_and_slide()


func _on_ready() -> void:
	collision_layer = 1
	
