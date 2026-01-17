extends StaticBody2D
@onready var ball: CharacterBody2D = $Ball

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func hit():
	# Play a sound? Spawn a particle?
	queue_free() # Safely delete at end of frame
