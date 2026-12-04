extends CharacterBody2D

var pull = false
var caught = false
var speed = 250.0

func _ready() -> void:
	await get_tree().create_timer(2.0).timeout
	pull = true
	await get_tree().create_timer(2.0).timeout
	queue_free()

func _process(delta: float) -> void:
	if not pull:
		position += transform.x * speed * delta
	elif pull:
		position -= transform.x * speed * delta
		if caught:
			global.player.global_position = $Marker2D.global_position

func _on_area_2d_body_entered(body: Node2D) -> void:
	pull = true
	caught = true
