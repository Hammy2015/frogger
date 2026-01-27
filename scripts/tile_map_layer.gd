extends TileMapLayer

@onready var frogger_ref = $Frogger
var frog_on_log_ref
var water_check

const CAR_VELOCITY = 300
const CAR_MIN_TIME = 2
const CAR_MAX_TIME = 7

const LOG_VELOCITY = 300
const LOG_MIN_TIME = 2
const LOG_MAX_TIME = 5

@export var car_scene: PackedScene
@export var log_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	frogger_ref.position = Vector2(108 * 6 - 54, 108 * 13 - 54)
	new_game()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if frog_on_log_ref:
		var frog_pos = frogger_ref.position
		frog_pos = Vector2(frog_pos.x + delta * frog_on_log_ref.linear_velocity.x, frog_pos.y)
		frogger_ref.position = frog_pos
		water_check = false
	#Added below two because first frame moving to water does not register collission so added water_check to see if player has been on water more than one frame
	elif get_cell_atlas_coords(local_to_map(frogger_ref.position)) == Vector2i(0,0) and !water_check:
		water_check = true
	elif get_cell_atlas_coords(local_to_map(frogger_ref.position)) == Vector2i(0,0) and water_check:
		game_over()

func new_game():
	get_tree().call_group("mobs", "queue_free")
	$Car1Timer.start()
	$Car2Timer.start()
	$Car3Timer.start()
	$Car4Timer.start()
	$Car5Timer.start()
	$Log1Timer.start()
	$Log2Timer.start()
	$Log3Timer.start()
	$Log4Timer.start()
	$Log5Timer.start()

func request_move(unit, direction: Vector2i):
	var cell_start = local_to_map(unit.position)
	var cell_target = cell_start + direction
	
	#var cell_tile_id = get_cell_source_id(cell_target)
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
	#Creates car in given spot (Marker2D)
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
	var log = log_scene.instantiate()
	
	log.position = pointer.position
	var velocity
	if log_number % 2 == 1:
		velocity = Vector2(CAR_VELOCITY,0)
	else:
		velocity = Vector2(CAR_VELOCITY * -1, 0)
	log.linear_velocity = velocity
	
	add_child(log)
	
	#if log_number % 2 == 1:
		#log[0].set_type("right")
	#else:
		#log[0].set_type("left")
	#
	#log.append(log_scene.instantiate())
	#log[1].set_type("middle")
	#
	#log.append(log_scene.instantiate())	
	#if log_number % 2 == 1:
		#log[2].set_type("left")
	#else:
		#log[2].set_type("right")
	#
	#for x in log:
		## spawn log section, then await till section has moved enough that next one can spawn
		#$Log1Path/PathFollow2D.add_child(x)
		#$Log1SecTimer.start()
		#await $Log1SecTimer.timeout

func game_over():
	$Car1Timer.stop()
	$Car2Timer.stop()
	$Car3Timer.stop()
	$Car4Timer.stop()
	$Car5Timer.stop()
	$Log1Timer.stop()
	$Log2Timer.stop()
	$Log3Timer.stop()
	$Log4Timer.stop()
	$Log5Timer.stop()

func _on_car_1_timer_timeout() -> void:
	spawn_car(1, $Car1Marker)
	$Car1Timer.wait_time = randf_range(CAR_MIN_TIME, CAR_MAX_TIME)
	$Car1Timer.start()



func _on_car_2_timer_timeout() -> void:
	spawn_car(2, $Car2Marker)
	$Car2Timer.wait_time = randf_range(CAR_MIN_TIME, CAR_MAX_TIME)
	$Car2Timer.start()

func _on_car_3_timer_timeout() -> void:
	spawn_car(3, $Car3Marker)
	$Car3Timer.wait_time = randf_range(CAR_MIN_TIME, CAR_MAX_TIME)
	$Car3Timer.start()


func _on_car_4_timer_timeout() -> void:
	spawn_car(4, $Car4Marker)
	$Car4Timer.wait_time = randf_range(CAR_MIN_TIME, CAR_MAX_TIME)
	$Car4Timer.start()


func _on_car_5_timer_timeout() -> void:
	spawn_car(5, $Car5Marker)
	$Car5Timer.wait_time = randf_range(CAR_MIN_TIME, CAR_MAX_TIME)
	$Car5Timer.start()


func _on_log_1_timer_timeout() -> void:
	spawn_log(1,$Log1Marker)
	$Log1Timer.wait_time = randf_range(LOG_MIN_TIME, LOG_MAX_TIME)
	$Log1Timer.start()
	pass # Replace with function body.


func _on_log_2_timer_timeout() -> void:
	spawn_log(2,$Log2Marker)
	$Log2Timer.wait_time = randf_range(LOG_MIN_TIME, LOG_MAX_TIME)
	$Log2Timer.start()
	pass # Replace with function body.


func _on_log_3_timer_timeout() -> void:
	spawn_log(3,$Log3Marker)
	$Log3Timer.wait_time = randf_range(LOG_MIN_TIME, LOG_MAX_TIME)
	$Log3Timer.start()
	pass # Replace with function body.


func _on_log_4_timer_timeout() -> void:
	spawn_log(4,$Log4Marker)
	$Log4Timer.wait_time = randf_range(LOG_MIN_TIME, LOG_MAX_TIME)
	$Log4Timer.start()
	pass # Replace with function body.


func _on_log_5_timer_timeout() -> void:
	spawn_log(5,$Log5Marker)
	$Log5Timer.wait_time = randf_range(LOG_MIN_TIME, LOG_MAX_TIME)
	$Log5Timer.start()
	pass # Replace with function body.


func _on_frogger_car_hit() -> void:
	game_over()
	pass # Replace with function body.


func _on_frogger_log_hit(body: Node2D) -> void:
	frog_on_log_ref = body
	pass # Replace with function body.


func _on_frogger_body_exited(body: Node2D) -> void:
	frog_on_log_ref = null
	pass # Replace with function body.
