extends CharacterBody2D

@onready var anim1 = get_node("AnimationPlayer")


func _on_ready() -> void:
	anim1.play("intro")
	collision_layer = 1
