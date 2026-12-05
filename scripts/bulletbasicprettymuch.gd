extends CharacterBody2D

var speed : float = 600.0
var time : float = 0.4
var mini = false

func _ready() -> void:
	if mini:
		$sprite.region_rect = Rect2(108.0, 46.0, 6.0, 3.0)
	await get_tree().create_timer(time).timeout
	queue_free()

func _process(delta: float) -> void:
	position += transform.x * speed * delta

func reflect():
	rotation += PI


func _on_fabababa_body_entered(body: Node2D) -> void:
	if mini:
		queue_free()


func _on_timer_timeout() -> void:
	queue_free()
