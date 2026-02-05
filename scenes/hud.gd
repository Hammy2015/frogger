extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_time(time):
	var time_left = round(time)
	$TimerLabel.text = str(time_left)

func update_score(score):
	var new_score = round(score)
	$ScoreLabel.text = str(new_score)

func update_message(new_message: String = "Get Ready!"):
	$MessageLabel.text = str(new_message)
