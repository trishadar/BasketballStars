extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var holdingBall = false
var busyShooting = false

@onready var anim = get_node("AnimationPlayer")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if GlobalData.canMove == true and GlobalData.garciaStunned == false:
		# Handle jump.
		if Input.is_action_just_pressed("ui_up") and is_on_floor():
			velocity.y = JUMP_VELOCITY
			if holdingBall == true:
				anim.play("fallGarcia")
			else:
				anim.play("fallGarciaNoBall")

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var direction := Input.get_axis("ui_left", "ui_right")
		if direction:
			velocity.x = direction * SPEED
			if velocity.y == 0:
				if holdingBall == true:
					anim.play("runGarcia")
				else:
					anim.play("runGarciaNoBall")
			GlobalData.garciaPositionX = position.x
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			if velocity.y == 0:
				# Handle pump or block
				if Input.is_action_pressed("ui_down") and is_on_floor():
					if holdingBall == true:
						anim.play("pumpGarcia")
						anim.seek(.3, true)
					else:
						anim.play("blockGarcia")
						anim.seek(.2, true)
				elif Input.is_action_pressed("ui_L") and is_on_floor():
					if holdingBall == false and busyShooting == false:
						anim.play("stealGarcia")
				else:
					if holdingBall == true:
						anim.play("idleGarcia")
					else:
						anim.play("idleGarciaNoBall")
	if Input.is_action_pressed("ui_b") and is_on_floor() and GlobalData.watsonHoldingBall == false:
		var loc = abs(GlobalData.watsonPositionX - GlobalData.garciaPositionX)
		# print("loc: " + str(loc))
		if loc < 120:
			# print("playing garciaDizzy")
			anim.play("garciaDizzy")
	if velocity.y > 0:
		if holdingBall == true:
			anim.play("fallGarcia")
		else:
			anim.play("fallGarciaNoBall")
	else:
		if GlobalData.canMove == false:
			anim.play("idleGarciaNoBall")

	move_and_slide()


func _on_ready() -> void:
	collision_layer = 1
	get_node("AnimatedSprite2D").flip_h = true
