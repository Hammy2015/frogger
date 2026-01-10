extends Node

const SAVE_PATH = "user://highscores.dat"
#var highscores: Highscores
var highscores

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func load_highscores():
	if FileAccess.file_exists(SAVE_PATH):
		print("file found")
		var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		var data = file.get_var()
		file.close()
		
		#Create a new Highscores resource and populate it
		var loaded_scores = []
		for x in data:
			loaded_scores.append(x)
		highscores = loaded_scores
		return loaded_scores
	else:
		print("file not found")
		#Return a new, emtpy Highscores resource if the file doesn't exist
		highscores = []
		return []

func save_highscores():
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	# Use store_var to save the array of scores directly
	file.store_var(highscores)
	file.close()

func add_new_highscore(score: int):
	print(score)
	highscores.append(score)
	# Sort the array in descending order by score
	highscores.sort()
	# Keep only the top 10 scores
	if highscores.size() > 10:
		highscores.resize(10)
	save_highscores()
