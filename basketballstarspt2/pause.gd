extends Node2D

@onready var music = $music
@onready var scoreWatson = $scoreWatson
@onready var scoreGarcia = $scoreGarcia

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")


func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://node_3d.tscn")


func _on_button_3_pressed() -> void:
	music.playing = !music.playing
	GlobalData.musicPlaying = music.playing


func _on_ready() -> void:
	music.playing = GlobalData.musicPlaying
	scoreWatson.text = str(GlobalData.scoreWatson)
	scoreGarcia.text = str(GlobalData.scoreGarcia)
	GlobalData.canMove = false
	
	var animW = $watsonReaction.get_node("AnimationPlayer")
	var animG = $garciaReaction.get_node("AnimationPlayer")
	
	if GlobalData.gameOver == false:
		$Button.visible = true
		$Button2.visible = true
		$next.visible = false
		$GamePaused.visible = true
		$Lost.visible = false
		$Won.visible = false
		$watsonReaction.visible = false
		$garciaReaction.visible = false
	else:
		$Button.visible = false
		$Button2.visible = false
		$next.visible = true
		$GamePaused.visible = false
		if GlobalData.scoreWatson > GlobalData.scoreGarcia:
			$Won.visible = true
			$Lost.visible = false
			animW.play("watsonCheer")
			animG.play("garciaCry")
		else:
			$Lost.visible = true
			$Won.visible = false
			animW.play("watsonCry")
			animG.play("garciaCheer")
		$watsonReaction.visible = true
		$garciaReaction.visible = true
		
	


func _on_next_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")
