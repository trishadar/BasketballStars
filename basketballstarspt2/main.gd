extends Node2D

@onready var music = $music

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_play_pressed() -> void:
	GlobalData.scoreWatson = 0
	GlobalData.scoreGarcia = 0
	GlobalData.timeLeft = 60
	GlobalData.watsonHoldingBall = false
	GlobalData.garciaHoldingBall = false
	GlobalData.watsonPositionX = 400
	GlobalData.watsonPositionY = 300
	GlobalData.garciaPositionX = 740
	GlobalData.garciaPositionY = 300
	GlobalData.ballPositionX = 580
	GlobalData.canMove = false
	get_tree().change_scene_to_file("res://node_3d.tscn")

func _on_button_2_pressed() -> void:
	music.playing = !music.playing
	GlobalData.musicPlaying = music.playing


func _on_ready() -> void:
	music.playing = GlobalData.musicPlaying
	GlobalData.gameOver = false
