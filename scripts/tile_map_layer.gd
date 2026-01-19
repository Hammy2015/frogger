extends TileMapLayer

@onready var frogger_ref = $Frogger
const CAR_VELOCITY = 300

@export var car_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	frogger_ref.position = Vector2(108 * 6 - 54, 108 * 13 - 54)
	new_game()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func new_game():
	get_tree().call_group("mobs", "queue_free")
	$Car1Timer.start()
	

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

func spawn_car(car_number):
	#TODO: spawn car on given lane
	var car = car_scene.instantiate()
	
	match car_number:
		1:
			print("creating car 1")
			car.position = $Car1Marker.position
			car.rotation = PI
			var velocity = Vector2(200,0)
			car.linear_velocity = velocity
	
	add_child(car)
	
	pass

func game_over():
	$Car1Timer.stop()
	$Car2Timer.stop()
	$Car3Timer.stop()
	$Car4Timer.stop()
	$Car5Timer.stop()

func _on_car_1_timer_timeout() -> void:
	print("Timer1 ended")
	spawn_car(1)
	$Car1Timer.wait_time = randf_range(2,10)
	$Car1Timer.start()
	pass # Replace with function body.
