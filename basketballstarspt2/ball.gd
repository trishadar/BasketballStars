extends RigidBody2D

@onready var gameManager = %gameManager

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		visible = false
		
		gravity_scale = 0
		linear_velocity = Vector2.ZERO
		angular_velocity = 0
		freeze_mode = RigidBody2D.FREEZE_MODE_KINEMATIC
		
		collision_layer = 0
		body.holdingBall = true
		body.collision_layer = 0
		GlobalData.garcia.collision_layer = 0
		# print("watson touched")
	elif body.name == "garcia":
		visible = false
		
		gravity_scale = 0
		linear_velocity = Vector2.ZERO
		angular_velocity = 0
		freeze_mode = RigidBody2D.FREEZE_MODE_KINEMATIC
		
		collision_layer = 0
		body.holdingBall = true
		body.collision_layer = 0
		GlobalData.watson.collision_layer = 0
		# print("garcia touched")
	# if body.name == "net":
		# print("net touched")
	# if body.name == "net2":
		# print("net2 touched")

	
func _on_ready() -> void:
	collision_layer = 1
	# ball.mode = RigidBody2D.mode
	
	
