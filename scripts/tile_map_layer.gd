extends TileMapLayer

@onready var frogger_ref = $Frogger

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	frogger_ref.position = Vector2(108 * 6 - 54, 108 * 13 - 54)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func request_move(unit, direction: Vector2i):
	var cell_start = local_to_map(unit.position)
	var cell_target = cell_start + direction
	
	#var cell_tile_id = get_cell_source_id(cell_target)
	var cell_tile_id = get_cell_atlas_coords(cell_target)
	print(cell_tile_id)
	if cell_tile_id == Vector2i(-1,-1):
		print("No Tile Found")
	elif cell_tile_id == Vector2i(0,0):
		return direction
	elif cell_tile_id:
		return direction
	else:
		print("No Tile Found")
