extends CharacterBody2D

@export var speed: float = 450.0
@export var labelText: Label
var score = 0

func _physics_process(delta: float) -> void:
	# Get the input for the direction
	var direction = Input.get_axis("move_left", "move_right")

	velocity.x = direction * speed

	move_and_slide()
