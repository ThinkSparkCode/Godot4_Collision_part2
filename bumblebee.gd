extends CharacterBody2D


var speed: int = 80 #pixel/s
var direction: int = -1
var bob_frequency: float = 4.0
var bob_amplitude: float = 40

var _time: float = 0.0

func _physics_process(delta: float) -> void:
	_time += delta
	if is_on_wall():
		direction = -direction
		$Sprite2D.flip_h = not $Sprite2D.flip_h
	
	velocity.x = speed * direction
	velocity.y = cos(_time * bob_frequency) * bob_amplitude
	move_and_slide()
