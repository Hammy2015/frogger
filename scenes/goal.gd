extends Area2D

@export var active = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name = "Goal"
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func achieved():
	hide()
	print($CollisionShape2D.disabled)
	#$CollisionShape2D.set_deferred("disabled",true)
	$CollisionShape2D.disabled = true
	active = false

func get_active():
	return active
