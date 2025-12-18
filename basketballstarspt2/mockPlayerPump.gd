extends CharacterBody2D

@onready var anim = get_node("AnimationPlayer")


func _on_ready() -> void:
	anim.play("pump")
