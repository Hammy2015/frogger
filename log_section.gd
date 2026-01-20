extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_type(type):
	match type:
		"left":
			$Sprite2D.texture = load("res://assets/frogger_log_end.png")
		"mid":
			$Sprite2D.texture = load("res://assets/frogger_log_middle.png")
		"right":
			$Sprite2D.texture = load("res://assets/frogger_log_end.png")
			rotate(PI)
	
	$Sprite2D.queue_redraw()
