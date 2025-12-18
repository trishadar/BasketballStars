extends Node2D

@onready var music = $music
@onready var watson = $Player
@onready var garcia = $garcia
@onready var netWatson = $net
@onready var netGarcia = $net2
@onready var ball = $RigidBody2D
@onready var update = $gameManager/update

func _on_button_pressed() -> void:
	GlobalData.watsonPositionX = watson.position.x
	GlobalData.watsonPositionY = watson.position.y
	GlobalData.garciaPositionX = garcia.position.x
	GlobalData.garciaPositionY = garcia.position.y
	GlobalData.watsonHoldingBall = watson.holdingBall
	GlobalData.garciaHoldingBall = garcia.holdingBall
	GlobalData.ballPositionX = ball.position.x
	get_tree().change_scene_to_file("res://pause.tscn")

func _on_button_2_pressed() -> void:
	music.playing = !music.playing
	GlobalData.musicPlaying = music.playing

func _on_button_3_pressed() -> void:
	GlobalData.watsonPositionX = watson.position.x
	GlobalData.watsonPositionY = watson.position.y
	GlobalData.garciaPositionX = garcia.position.x
	GlobalData.garciaPositionY = garcia.position.y
	GlobalData.watsonHoldingBall = watson.holdingBall
	GlobalData.garciaHoldingBall = garcia.holdingBall
	GlobalData.ballPositionX = ball.position.x
	get_tree().change_scene_to_file("res://info.tscn")

func _on_ready() -> void:
	
	ball.add_collision_exception_with(netWatson)
	ball.add_collision_exception_with(netGarcia)
	netWatson.add_collision_exception_with(ball)
	netGarcia.add_collision_exception_with(ball)
	
	GlobalData.watson = watson
	GlobalData.garcia = garcia
	GlobalData.netWatson = netWatson
	GlobalData.netGarcia = netGarcia
	
	watson.position.x = GlobalData.watsonPositionX
	watson.position.y = GlobalData.watsonPositionY
	garcia.position.x = GlobalData.garciaPositionX
	garcia.position.y = GlobalData.garciaPositionY
	watson.holdingBall = GlobalData.watsonHoldingBall
	garcia.holdingBall = GlobalData.garciaHoldingBall
	ball.position.x = GlobalData.ballPositionX
	
	if watson.holdingBall == true or garcia.holdingBall == true:
		ball.visible = false
		ball.gravity_scale = 0
		ball.linear_velocity = Vector2.ZERO
		ball.angular_velocity = 0
		ball.freeze_mode = RigidBody2D.FREEZE_MODE_KINEMATIC
		ball.collision_layer = 0
		watson.collision_layer = 0
		garcia.collision_layer = 0
	
	music.playing = GlobalData.musicPlaying
	print(music.playing)
	
	update.text = GlobalData.update
	watson.add_collision_exception_with(garcia)
	garcia.add_collision_exception_with(watson)
	
	watson.add_collision_exception_with(netWatson)
	garcia.add_collision_exception_with(netWatson)
	watson.add_collision_exception_with(netGarcia)
	garcia.add_collision_exception_with(netGarcia)
	
	netWatson.add_collision_exception_with(garcia)
	netWatson.add_collision_exception_with(watson)
	netGarcia.add_collision_exception_with(garcia)
	netGarcia.add_collision_exception_with(watson)
	
	ball.gravity_scale = 1

func garciaScores():
	var tree = get_tree()
	GlobalData.update = "SCORE!"
	update.text = GlobalData.update
	
	# await get_tree().create_timer(0.5).timeout
	var distance = abs((ball.position.x - (netGarcia.position.x+70)))
	var yDiff = 17
	
	for i in range(40, 0, -1):
		ball.position.x -= distance/40
		ball.position.y -= yDiff
		yDiff -= 0.7
		if tree:
			await tree.create_timer(.01).timeout
		else:
			print("tree is null")
		
	ball.gravity_scale = 1
	if tree:
		await tree.create_timer(1).timeout
	else:
		print("tree is null")
	GlobalData.lastTimeStop = GlobalData.timeLeft
	update.visible = true
	if tree:
		await tree.create_timer(2).timeout
	else:
		print("tree is null")
	
	update.visible = false
	garcia.holdingBall = false
	watson.holdingBall = false
	
	GlobalData.watsonHoldingBall = false
	GlobalData.garciaHoldingBall = false
	GlobalData.watsonPositionX = 400
	GlobalData.watsonPositionY = 300
	GlobalData.garciaPositionX = 740
	GlobalData.garciaPositionY = 300
	GlobalData.ballPositionX = 580
	
	GlobalData.canMove = false
	get_tree().reload_current_scene()
	%gameManager.add_point_garcia()
	
func watsonScores():
	var tree = get_tree()
	GlobalData.update = "SCORE!"
	update.text = GlobalData.update
	
	# await get_tree().create_timer(0.5).timeout
	var distance = abs(((netWatson.position.x+70) - ball.position.x))
	var yDiff = 17
	
	for i in range(40, 0, -1):
		ball.position.x += distance/40
		ball.position.y -= yDiff
		yDiff -= 0.7
		await get_tree().create_timer(0.01).timeout
		
	ball.gravity_scale = 1
	if tree:
		await tree.create_timer(1).timeout
	else:
		print("tree is null")
	GlobalData.lastTimeStop = GlobalData.timeLeft
	update.visible = true
	if tree:
		await tree.create_timer(2).timeout
	else:
		print("tree is null")
	
	update.visible = false
	garcia.holdingBall = false
	watson.holdingBall = false
	
	GlobalData.watsonHoldingBall = false
	GlobalData.garciaHoldingBall = false
	GlobalData.watsonPositionX = 400
	GlobalData.watsonPositionY = 300
	GlobalData.garciaPositionX = 740
	GlobalData.garciaPositionY = 300
	GlobalData.ballPositionX = 580
	
	GlobalData.canMove = false
	get_tree().reload_current_scene()
	%gameManager.add_point_watson()

func _input(event: InputEvent) -> void:
	var tree = get_tree()
	# print("key pressed")
	if event is InputEventKey and event.pressed and event.keycode == KEY_B:
		var jumping = false
		if watson.position.y > 0:
			jumping = true
		if watson.holdingBall == true:
			garcia.remove_collision_exception_with(ball)
			watson.remove_collision_exception_with(ball)
			ball.gravity_scale = 0
			ball.linear_velocity = Vector2.ZERO
			ball.angular_velocity = 0
			ball.freeze_mode = RigidBody2D.FREEZE_MODE_KINEMATIC
			# print("Ball freeze mode: ", ball.freeze_mode)
			ball.global_position.x = watson.global_position.x + 100
			ball.global_position.y = watson.global_position.y - 130
			# print("ball: " + str(ball.global_position.x))
			# print("watson: " + str(watson.global_position.x))
			ball.collision_layer = 1
			ball.visible = true
			watson.holdingBall = false
			watson.busyShooting = true
			watson.collision_layer = 1
			# print("watson shoots")
			
			if abs(netWatson.position.x - ball.position.x) < 300:
				watsonScores()
				
			elif abs(netWatson.position.x - ball.position.x) >= 300 and abs(netWatson.position.x - ball.position.x) < 500:
				# await get_tree().create_timer(0.5).timeout
				var randomNumber = randi_range(0,2)
				# var randomNumber = 0
				print("randomNumber: " + str(randomNumber))
				# if 0, does not make shot. if not, does make shot
				
				if randomNumber == 0:
					var distance = abs(((netWatson.position.x+70) - ball.position.x)) - 50
					var yDiff = 17
					if jumping == true:
						yDiff -= (1 + distance/1000)
					for i in range(40, 0, -1):
						ball.position.x += distance/40
						ball.position.y -= yDiff
						yDiff -= 0.7
						if tree:
							await tree.create_timer(.01).timeout
						else:
							print("tree is null")
					ball.gravity_scale = 1
					if tree:
						await tree.create_timer(1).timeout
					else:
						print("tree is null")
					GlobalData.ballPositionX = ball.position.x
					
					garcia.collision_layer = 1
				else:
					watsonScores()
					
			elif netWatson.position.x - ball.position.x > 700:
				var distance = abs(((netWatson.position.x+70) - ball.position.x)) - 50
				var yDiff = 17
				if jumping == true:
					yDiff -= (1 + distance/1000)
				for i in range(40, 0, -1):
					ball.position.x += distance/40
					ball.position.y -= yDiff
					yDiff -= 0.7
					if tree:
						await tree.create_timer(.01).timeout
					else:
						print("tree is null")
				ball.gravity_scale = 1
				if tree:
					await tree.create_timer(1).timeout
				else:
					print("tree is null")
				GlobalData.ballPositionX = ball.position.x
				
				garcia.collision_layer = 1
				
			else:
				
				# await get_tree().create_timer(0.5).timeout
				var randomNumber = randi_range(0,2)
				# var randomNumber = 0
				print("randomNumber: " + str(randomNumber))
				# if 0, does not make shot. if not, does make shot
				
				if randomNumber == 0 or randomNumber == 1:
					var distance = abs(((netWatson.position.x+70) - ball.position.x)) - 50
					var yDiff = 17
					if jumping == true:
						yDiff -= (1 + distance/1000)
					for i in range(40, 0, -1):
						ball.position.x += distance/40
						ball.position.y -= yDiff
						yDiff -= 0.7
						if tree:
							await tree.create_timer(.01).timeout
						else:
							print("tree is null")
					ball.gravity_scale = 1
					if tree:
						await tree.create_timer(1).timeout
					else:
						print("tree is null")
					GlobalData.ballPositionX = ball.position.x
					
					garcia.collision_layer = 1
				else:
					watsonScores()
				
		else:
			var loc = abs(watson.position.x - garcia.position.x)
			if (garcia.holdingBall == true and loc < 120):
				GlobalData.garciaStunned = true
				
				garcia.holdingBall = false
				GlobalData.garciaHoldingBall = garcia.holdingBall
				garcia.remove_collision_exception_with(ball)
				watson.remove_collision_exception_with(ball)
				ball.gravity_scale = 0
				ball.linear_velocity = Vector2.ZERO
				ball.angular_velocity = 0
				ball.freeze_mode = RigidBody2D.FREEZE_MODE_KINEMATIC
				# print("Ball freeze mode: ", ball.freeze_mode)
				ball.global_position.x = garcia.global_position.x + 120
				ball.global_position.y = garcia.global_position.y
				if tree:
					await tree.create_timer(.01).timeout
				else:
					print("tree is null")
				ball.collision_layer = 1
				garcia.collision_layer = 1
				watson.collision_layer = 1
				ball.gravity_scale = 1
				ball.visible = true
				
				if tree:
					await tree.create_timer(2).timeout
				else:
					print("tree is null")
				GlobalData.garciaStunned = false
				
				
				
				
			
	elif event is InputEventKey and event.is_released() and event.keycode == KEY_B:
		watson.busyShooting = false
	if event is InputEventKey and event.pressed and event.keycode == KEY_L:
		var jumping = false
		if (garcia.position.y > 0):
			jumping = true
		if garcia.holdingBall == true:
			garcia.remove_collision_exception_with(ball)
			watson.remove_collision_exception_with(ball)
			ball.gravity_scale = 0
			ball.linear_velocity = Vector2.ZERO
			ball.angular_velocity = 0
			ball.freeze_mode = RigidBody2D.FREEZE_MODE_KINEMATIC
			# print("Ball freeze mode: ", ball.freeze_mode)
			ball.global_position.x = garcia.global_position.x - 100
			ball.global_position.y = garcia.global_position.y - 130
			# print("ball: " + str(ball.global_position.x))
			# print("garcia: " + str(garcia.global_position.x))
			ball.collision_layer = 1
			ball.visible = true
			garcia.holdingBall = false
			garcia.busyShooting = true
			garcia.collision_layer = 1
			# print("garcia shoots")
			
			if abs(ball.position.x - netGarcia.position.x) < 300:
				garciaScores()
			elif abs(ball.position.x - netGarcia.position.x) >= 300 and abs(ball.position.x - netGarcia.position.x) < 500:
				# await get_tree().create_timer(0.5).timeout
				var randomNumber = randi_range(0,2)
				# var randomNumber = 0
				print("randomNumber: " + str(randomNumber))
				# if 0, does not make shot. if not, does make shot
				
				if randomNumber == 0:
					var distance = abs(((netGarcia.position.x+70) - ball.position.x)) -50
					var yDiff = 17
					if jumping == true:
						yDiff -= (1 + distance/1000)
					for i in range(40, 0, -1):
						ball.position.x -= distance/40
						ball.position.y -= yDiff
						yDiff -= 0.7
						if tree:
							await tree.create_timer(.01).timeout
						else:
							print("tree is null")
					ball.gravity_scale = 1
					if tree:
						await tree.create_timer(1).timeout
					else:
						print("tree is null")
					GlobalData.ballPositionX = ball.position.x
					
					watson.collision_layer = 1
				else:
					garciaScores()
			
			elif abs(ball.position.x - netGarcia.position.x) > 700:
				var distance = abs(((netGarcia.position.x+70) - ball.position.x)) -50
				var yDiff = 17
				if jumping == true:
					yDiff -= (1 + distance/1000)
				for i in range(40, 0, -1):
					ball.position.x -= distance/40
					ball.position.y -= yDiff
					yDiff -= 0.7
					if tree:
						await tree.create_timer(.01).timeout
					else:
						print("tree is null")
				ball.gravity_scale = 1
				if tree:
					await tree.create_timer(1).timeout
				else:
					print("tree is null")
				GlobalData.ballPositionX = ball.position.x
				
				watson.collision_layer = 1
			
			else:
				# await get_tree().create_timer(0.5).timeout
				var randomNumber = randi_range(0,2)
				# var randomNumber = 0
				print("randomNumber: " + str(randomNumber))
				# if 0, does not make shot. if not, does make shot
				
				if randomNumber == 0  or randomNumber == 1:
					var distance = abs(((netGarcia.position.x+70) - ball.position.x)) -50
					var yDiff = 17
					if jumping == true:
						yDiff -= (1 + distance/1000)
					for i in range(40, 0, -1):
						ball.position.x -= distance/40
						ball.position.y -= yDiff
						yDiff -= 0.7
						if tree:
							await tree.create_timer(.01).timeout
						else:
							print("tree is null")
					ball.gravity_scale = 1
					if tree:
						await tree.create_timer(1).timeout
					else:
						print("tree is null")
					GlobalData.ballPositionX = ball.position.x
					
					watson.collision_layer = 1
				else:
					garciaScores()
		else:
			var loc = abs(watson.position.x - garcia.position.x)
			if (watson.holdingBall == true and loc < 120):
				GlobalData.watsonStunned = true
				watson.holdingBall = false
				GlobalData.watsonHoldingBall = watson.holdingBall
				garcia.remove_collision_exception_with(ball)
				watson.remove_collision_exception_with(ball)
				ball.gravity_scale = 0
				ball.linear_velocity = Vector2.ZERO
				ball.angular_velocity = 0
				ball.freeze_mode = RigidBody2D.FREEZE_MODE_KINEMATIC
				# print("Ball freeze mode: ", ball.freeze_mode)
				ball.global_position.x = watson.global_position.x - 120
				ball.global_position.y = watson.global_position.y
				if tree:
					await tree.create_timer(.01).timeout
				else:
					print("tree is null")
				ball.collision_layer = 1
				garcia.collision_layer = 1
				watson.collision_layer = 1
				ball.gravity_scale = 1
				ball.visible = true
				
				if tree:
					await tree.create_timer(2).timeout
				else:
					print("tree is null")
				GlobalData.watsonStunned = false
				
			
	elif event is InputEventKey and event.is_released() and event.keycode == KEY_L:
		garcia.busyShooting = false
