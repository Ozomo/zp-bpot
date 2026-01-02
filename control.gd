extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	size.x = 1920/2
	size.y = 1080/2
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	set_position(find_parent("Player").find_child("CharacterBody2D").position - Vector2(1920/4,1080/4))
	pass
