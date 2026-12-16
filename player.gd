extends CharacterBody2D

var speed: int = 200 #pixel/s
var direction: int = 1

func _physics_process(delta: float) -> void:
	if is_on_wall():
		direction = -direction
	velocity.x = speed * direction
	move_and_slide()
