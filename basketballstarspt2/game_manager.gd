extends Node

@onready var scoreW = GlobalData.scoreWatson
@onready var scoreG = GlobalData.scoreGarcia
@onready var scoreWatson = $scoreWatson
@onready var scoreGarcia = $scoreGarcia
@onready var scoreLabel2 = $scoreLabel2
@onready var scoreLabel3 = $scoreLabel3
@onready var update = $update

func add_point_watson():
	GlobalData.scoreWatson += 1
	scoreW += 1
	scoreWatson.text = str(scoreW)
	update.text = "SCORE!"
	GlobalData.update = update.text
	
func add_point_garcia():
	GlobalData.scoreGarcia += 1
	scoreG += 1
	scoreGarcia.text = str(scoreG)
	update.text = "SCORE!"
	GlobalData.update = update.text


func _on_ready() -> void:
	scoreWatson.text = str(scoreW)
	scoreGarcia.text = str(scoreG)
	update.visible = false
	GlobalData.update = update.text
	startCountdown()
	startMainCountdown()
	
func startCountdown() -> void:
	var tree = get_tree()
	for i in range(3, 0, -1):
		scoreLabel2.text = str(i)
		if tree:
			await tree.create_timer(0.5).timeout
		else:
			print("tree is null")
	scoreLabel2.text = "O"
	GlobalData.canMove = true
	if tree:
		await tree.create_timer(0.5).timeout
	else:
		print("tree is null")
	scoreLabel2.visible = false
	
func startMainCountdown() -> void:
	var tree = get_tree()
	scoreLabel3.text = str(GlobalData.timeLeft)
	# print(GlobalData.timeLeft)
	if tree:
		await tree.create_timer(2).timeout
	else:
		print("tree is null")
	for i in range(GlobalData.timeLeft-1, -1, -1):
		scoreLabel3.text = str(i)
		GlobalData.timeLeft = i
		if tree:
			await tree.create_timer(1).timeout
		else:
			print("tree is null")
	
	if GlobalData.scoreWatson != GlobalData.scoreGarcia:	
		update.text = 'TIME!!!'
		update.visible = true
		if tree:
			await tree.create_timer(1).timeout
		else:
			print("tree is null")
		update.visible = false	
		GlobalData.gameOver = true
		get_tree().change_scene_to_file("res://pause.tscn")
	else:
		update.text = "OVERTIME"
		update.visible = true
		if tree:
			await tree.create_timer(1).timeout
		else:
			print("tree is null")
		update.visible = false	
		GlobalData.timeLeft = GlobalData.lastTimeStop
		if (GlobalData.timeLeft < 5):
			GlobalData.timeLeft = 5
		GlobalData.canMove = false
		get_tree().reload_current_scene()
	
	
