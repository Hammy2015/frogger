extends TileMapLayer

@onready var highscore_manager = $"../HighscoreManager"

@onready var frogger_ref = $Frogger
var frog_on_log_ref
var water_check
var water_check_arr

var score
var goals

const CAR_VELOCITY = 300
const CAR_MIN_TIME = 1
const CAR_MAX_TIME = 5

const LOG_VELOCITY = 300
const LOG_MIN_TIME = 3
const LOG_MAX_TIME = 5

@export var car_scene: PackedScene
@export var log_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	water_check_arr = []
	goals = []
	for x in $Goals.get_children():
		goals.append(x)
	score = 0
	reset()
	
	highscore_manager.load_highscores()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$"../HUD".update_time($ScoreTimer.time_left)
	
	##Added below two because first frame moving to water does not register collission so added water_check to see if player has been on water more than one frame
	if frog_on_log_ref:
		var frog_pos = frogger_ref.position
		frog_pos = Vector2(frog_pos.x + delta * frog_on_log_ref.linear_velocity.x, frog_pos.y)
		frogger_ref.position = frog_pos
		water_check_arr = []
	
	elif get_cell_atlas_coords(local_to_map(frogger_ref.position)) == Vector2i(0,0) and water_check_arr.size() <= 10:
		#TODO: Issue seems to be that frogger is getting on the log and then collission is not detecting
		print(water_check_arr.size())
		water_check_arr.append(true)
	elif get_cell_atlas_coords(local_to_map(frogger_ref.position)) == Vector2i(0,0) and water_check_arr.size() > 10:
		game_over(false)
		#stop_timers()
	elif get_cell_atlas_coords(local_to_map(frogger_ref.position)) != Vector2i(0,0):
		water_check_arr = []

func reset():
	$"../HUD".update_message()
	frogger_ref.set_active(false)
	frogger_ref.position = Vector2(108 * 6 - 54, 108 * 13 - 54)
	get_tree().call_group("mobs", "queue_free")
	start_timers()

func request_move(unit, direction: Vector2i):
	# Takes unit, direction, checks if given unit can move in the given direction 1 space
	# TODO: Could be changed to be recursive and move multiple spaces one direction
	
	var cell_start = local_to_map(unit.position)
	var cell_target = cell_start + direction
	
	var cell_tile_id = get_cell_atlas_coords(cell_target)

	if cell_tile_id == Vector2i(-1,-1):
		print("No Tile Found")
	elif cell_tile_id == Vector2i(0,0):
		return direction
	elif cell_tile_id:
		return direction
	else:
		print("No Tile Found")

func spawn_car(car_number, pointer: Marker2D):
	# Creates car in given spot (Marker2D)
	var car = car_scene.instantiate()
	
	car.position = pointer.position
	car.rotation = car_number * PI
	var velocity
	if car_number % 2 == 1:
		velocity = Vector2(CAR_VELOCITY,0)
	else:
		velocity = Vector2(CAR_VELOCITY * -1, 0)
	car.linear_velocity = velocity
	
	add_child(car)

func spawn_log(log_number, pointer: Marker2D):
	# Creates new log in given marker
	var log = log_scene.instantiate()
	
	log.position = pointer.position
	var velocity
	if log_number % 2 == 1:
		velocity = Vector2(CAR_VELOCITY,0)
	else:
		velocity = Vector2(CAR_VELOCITY * -1, 0)
	log.linear_velocity = velocity
	
	add_child(log)

func start_timers():
	#used to start spawning cars and logs
	$StartTimer.start()
	$Cars/Car1Timer.start(.5)
	$Cars/Car2Timer.start(.5)
	$Cars/Car3Timer.start(.5)
	$Cars/Car4Timer.start(.5)
	$Cars/Car5Timer.start(.5)
	$Logs/Log1Timer.start(.5)
	$Logs/Log2Timer.start(.5)
	$Logs/Log3Timer.start(.5)
	$Logs/Log4Timer.start(.5)
	$Logs/Log5Timer.start(.5)
	

func stop_timers():
	#used to stop spawning cars and logs
	$Cars/Car1Timer.stop()
	$Cars/Car2Timer.stop()
	$Cars/Car3Timer.stop()
	$Cars/Car4Timer.stop()
	$Cars/Car5Timer.stop()
	$Logs/Log1Timer.stop()
	$Logs/Log2Timer.stop()
	$Logs/Log3Timer.stop()
	$Logs/Log4Timer.stop()
	$Logs/Log5Timer.stop()
	$ScoreTimer.set_paused(true)

func goal_reached():
	# Give 1000 points per goal reached
	score += 1000 + $ScoreTimer.time_left * 20
	stop_timers()
	# Checks if any goals are active, if not, then go to game_over()
	var check = []
	for x in goals:
		check.append(x.active)
	
	if check.has(true):
		reset()
	else:
		game_over(true)
	
	
	$"../HUD".update_score(score)

func game_over(result: bool):
	# stop_timers()
	#TODO: finalize score based on time left on score timer and goals reached
	#TODO: Move back to the main menu
	if result:
		#TODO: anything that might happen for winning
		score += $ScoreTimer.time_left * 100
		
	
	highscore_manager.add_new_highscore(score)
	highscore_manager.save_highscores()
	
	#get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	get_tree().call_deferred("change_scene_to_file", "res://scenes/main_menu.tscn")

func _on_car_1_timer_timeout() -> void:
	spawn_car(1, $Cars/Car1Marker)
	$Cars/Car1Timer.wait_time = randf_range(CAR_MIN_TIME, CAR_MAX_TIME)
	$Cars/Car1Timer.start()


func _on_car_2_timer_timeout() -> void:
	spawn_car(2, $Cars/Car2Marker)
	$Cars/Car2Timer.wait_time = randf_range(CAR_MIN_TIME, CAR_MAX_TIME)
	$Cars/Car2Timer.start()


func _on_car_3_timer_timeout() -> void:
	spawn_car(3, $Cars/Car3Marker)
	$Cars/Car3Timer.wait_time = randf_range(CAR_MIN_TIME, CAR_MAX_TIME)
	$Cars/Car3Timer.start()


func _on_car_4_timer_timeout() -> void:
	spawn_car(4, $Cars/Car4Marker)
	$Cars/Car4Timer.wait_time = randf_range(CAR_MIN_TIME, CAR_MAX_TIME)
	$Cars/Car4Timer.start()


func _on_car_5_timer_timeout() -> void:
	spawn_car(5, $Cars/Car5Marker)
	$Cars/Car5Timer.wait_time = randf_range(CAR_MIN_TIME, CAR_MAX_TIME)
	$Cars/Car5Timer.start()


func _on_log_1_timer_timeout() -> void:
	spawn_log(1,$Logs/Log1Marker)
	$Logs/Log1Timer.wait_time = randf_range(LOG_MIN_TIME, LOG_MAX_TIME)
	$Logs/Log1Timer.start()
	pass # Replace with function body.


func _on_log_2_timer_timeout() -> void:
	spawn_log(2,$Logs/Log2Marker)
	$Logs/Log2Timer.wait_time = randf_range(LOG_MIN_TIME, LOG_MAX_TIME)
	$Logs/Log2Timer.start()
	pass # Replace with function body.


func _on_log_3_timer_timeout() -> void:
	spawn_log(3,$Logs/Log3Marker)
	$Logs/Log3Timer.wait_time = randf_range(LOG_MIN_TIME, LOG_MAX_TIME)
	$Logs/Log3Timer.start()
	pass # Replace with function body.


func _on_log_4_timer_timeout() -> void:
	spawn_log(4,$Logs/Log4Marker)
	$Logs/Log4Timer.wait_time = randf_range(LOG_MIN_TIME, LOG_MAX_TIME)
	$Logs/Log4Timer.start()
	pass # Replace with function body.


func _on_log_5_timer_timeout() -> void:
	spawn_log(5,$Logs/Log5Marker)
	$Logs/Log5Timer.wait_time = randf_range(LOG_MIN_TIME, LOG_MAX_TIME)
	$Logs/Log5Timer.start()
	pass # Replace with function body.


func _on_frogger_car_hit() -> void:
	stop_timers()
	game_over(false)
	pass # Replace with function body.


func _on_frogger_log_hit(body: Node2D) -> void:
	frog_on_log_ref = body
	pass # Replace with function body.


func _on_frogger_goal_hit(body: Node2D) -> void:
	body.achieved()
	goal_reached()
	pass # Replace with function body.


func _on_frogger_body_exited(body: Node2D) -> void:
	frog_on_log_ref = null
	pass # Replace with function body.


func _on_score_timer_timeout() -> void:
	print("Score Timer out")
	game_over(false)
	pass # Replace with function body.


func _on_start_timer_timeout() -> void:
	frogger_ref.set_active(true)
	$"../HUD".update_message(" ")
	if $ScoreTimer.is_paused():
		$ScoreTimer.set_paused(false)
	else:
		$ScoreTimer.start()
	pass # Replace with function body.
