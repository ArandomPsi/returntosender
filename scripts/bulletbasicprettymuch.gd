extends CharacterBody2D

var speed : float = 450.0
var time : float = 0.7

func _ready() -> void:
	await get_tree().create_timer(time).timeout
	queue_free()

func _process(delta: float) -> void:
	position += transform.x * speed * delta

func reflect():
	rotation += PI
