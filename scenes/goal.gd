extends Area2D

@onready var active = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func achieved():
	hide()
	$CollisionShape2D.set_deferred("disabled",true)
	active = false

func get_active():
	return active
