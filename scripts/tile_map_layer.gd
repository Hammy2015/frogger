extends TileMapLayer

@onready var frogger_ref = $Frogger
const CAR_VELOCITY = 300
const CAR_MIN_TIME = 2
const CAR_MAX_TIME = 7

const LOG_VELOCITY = 300

@export var car_scene: PackedScene
@export var log_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	frogger_ref.position = Vector2(108 * 6 - 54, 108 * 13 - 54)
	new_game()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Log1Path/PathFollow2D.progress += delta * LOG_VELOCITY
	pass

func new_game():
	get_tree().call_group("mobs", "queue_free")
	$Car1Timer.start()
	$Car2Timer.start()
	$Car3Timer.start()
	$Car4Timer.start()
	$Car5Timer.start()
	$Log1Timer.start()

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

func spawn_log(log_number, path: PathFollow2D):
	var log = []
	#first log
	log.append(log_scene.instantiate())
	
	if log_number % 2 == 1:
		log[0].set_type("right")
	else:
		log[0].set_type("left")
	
	log.append(log_scene.instantiate())
	log[1].set_type("middle")
	
	log.append(log_scene.instantiate())	
	if log_number % 2 == 1:
		log[2].set_type("left")
	else:
		log[2].set_type("right")
	
	for x in log:
		# spawn log section, then await till section has moved enough that next one can spawn
		$Log1Path/PathFollow2D.add_child(x)
		$Log1SecTimer.start()
		await $Log1SecTimer.timeout

func game_over():
	$Car1Timer.stop()
	$Car2Timer.stop()
	$Car3Timer.stop()
	$Car4Timer.stop()
	$Car5Timer.stop()

func _on_car_1_timer_timeout() -> void:
	spawn_car(1, $Car1Marker)
	$Car1Timer.wait_time = randf_range(CAR_MIN_TIME, CAR_MAX_TIME)
	$Car1Timer.start()

func _on_frogger_car_hit() -> void:
	game_over()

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
	spawn_log(1,$Log1Path/PathFollow2D)
	pass # Replace with function body.
