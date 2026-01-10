extends MarginContainer

@onready var highscore_manager = $HighscoreManager

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var high_scores = highscore_manager.load_highscores()
	var score_entry = ""
	print("started")
	for x in high_scores:
		score_entry = str(x) + "\n" + score_entry
	$HBoxContainer/VBoxContainer2/HighScore1.text = score_entry

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_texture_button_pressed() -> void:
	#var game = preload("res://scenes/world.tscn")
	#game.instantiate()
	get_tree().change_scene_to_file("res://scenes/world.tscn")
