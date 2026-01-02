extends ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_meta("HP", 80)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	set_position(find_parent("Player").find_child("CharacterBody2D").position - Vector2(45,-40))
	find_child("ColorRect").size.x = get_meta("HP")
	pass


func _on_area_2d_body_entered(body) -> void:
	if body.name == "CharacterBody2D":
		set_meta("HP", get_meta("HP")-10)
		print(get_meta("HP"))
	pass # Replace with function body.
