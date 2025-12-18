extends CharacterBody2D

func _on_ready() -> void:
	get_node("AnimatedSprite2D").flip_h = true
