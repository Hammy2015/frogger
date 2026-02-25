extends Area2D

signal car_hit
signal log_hit(body: Node2D)
signal goal_hit(area: Area2D)

const WALK_ANIMATION_TIME = .25

var start_pos
var input_dir
var grid_size

@onready var parent = get_parent()
@onready var active = false
@onready var animation_playback = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_pos = Vector2(108 * 6, 108 * 13 - 54)
	grid_size = parent.tile_set.tile_size.x
	z_index = 2


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	get_input_direction()
	if input_dir and active:
		var target_coordinates = parent.request_move(self, input_dir)
		if target_coordinates:
			move_to(target_coordinates)
		else:
			#TODO: do something when can't go to target
			pass

func get_input_direction():
	#handle movement by taking direction entered as input_dir value, then handled in _process()
	input_dir = Vector2.ZERO
	
	if Input.is_action_just_pressed("Up"):
		input_dir = Vector2(0,-1)
	if Input.is_action_just_pressed("Down"):
		input_dir = Vector2(0,1)
	if Input.is_action_just_pressed("Left"):
		input_dir = Vector2(-1,0)
	if Input.is_action_just_pressed("Right"):
		input_dir = Vector2(1,0)

func move_to(target_coordinates):
	#TODO: finish animation
	set_process(false)
	var move_direction = target_coordinates
	var target_position = position + Vector2(target_coordinates.x,target_coordinates.y) * grid_size
	animation_playback.play()
	
	if target_coordinates == Vector2i.UP:
		$AnimatedSprite2D.rotation_degrees = 0
	if target_coordinates == Vector2i.RIGHT:
		$AnimatedSprite2D.rotation_degrees = 90
	if target_coordinates == Vector2i.DOWN:
		$AnimatedSprite2D.rotation_degrees = 180
	if target_coordinates == Vector2i.LEFT:
		$AnimatedSprite2D.rotation_degrees = 270
	
	var tween = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_ELASTIC)
	tween.set_ease(Tween.EASE_IN)
	var end = $AnimatedSprite2D.position + Vector2(move_direction.x,move_direction.y) * grid_size
	tween.tween_property($AnimatedSprite2D, "position", end, WALK_ANIMATION_TIME)
	
	await tween.finished
	$AnimatedSprite2D.position = Vector2.ZERO
	position = target_position
	animation_playback.stop()
	
	set_process(true)

func start(pos):
	position = pos
	input_dir = Vector2.ZERO
	show()
	$CollisionShape2D.disabled = false

func death():
	hide()
	car_hit.emit()
	$CollisionShape2D.set_deferred("disabled",true)

func set_active(new_active: bool):
	active = new_active

func _on_body_entered(body: Node2D) -> void:
	if body.name.substr(0,3) == "Car":
		death()
		car_hit.emit()
	if body.name.substr(0,3) == "Log":
		log_hit.emit(body)


func _on_area_entered(area: Area2D) -> void:
	if area.name.substr(0,4) == "Goal":
		goal_hit.emit(area)
