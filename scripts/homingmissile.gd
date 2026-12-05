extends CharacterBody2D

var speed : float = 250.0
var time : float = 5.0
var homing : bool = false
var rotspeed = 2.25

func _ready() -> void:
	speed *= randf_range(0.6, 1.4)
	rotspeed *= randf_range(0.6, 1.4)
	await get_tree().create_timer(0.5).timeout
	homing = true
	await get_tree().create_timer(time - 0.5).timeout
	queue_free()

func _process(delta: float) -> void:
	position += transform.x * speed * delta
	if homing:
		rotation = rotate_toward(rotation, global_position.direction_to(global.playerpos).angle(), rotspeed * delta)

func reflect():
	rotation += PI
	homing = false


func _on_fabababa_body_entered(body: Node2D) -> void:
	queue_free()
