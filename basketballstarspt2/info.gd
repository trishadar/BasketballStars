extends Node2D

@onready var music = $music

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://node_3d.tscn")


func _on_button_3_pressed() -> void:
	music.playing = !music.playing
	GlobalData.musicPlaying = music.playing


func _on_ready() -> void:
	music.playing = GlobalData.musicPlaying
	GlobalData.canMove = false
