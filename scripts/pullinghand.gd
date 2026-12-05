extends CharacterBody2D

var stay = true
var pull = false
var caught = false
var speed = 1250.0
var timer = 0.0
var boss = null
var reflected = false
@onready var charge: GPUParticles2D = $charge
@onready var sprite: Sprite2D = $sprite


func _process(delta: float) -> void:
	sprite.scale.x = speed * 0.005 + 5
	if stay: return
	if not pull:
		global_position += transform.x * speed * delta
		timer += delta
		if timer >= 2.0:
			pull = true
		speed *= 0.98
	elif pull:
		global_position -= transform.x * speed * delta
		if reflected:
			speed = 350.0
			timer += delta
			if timer > 5.0:
				queue_free()
		else:
			rotation = rotate_toward(rotation, global_position.direction_to(boss.global_position).angle() + PI, 5 * delta)
			if caught:
				global.player.gopull($Marker2D.global_position, delta)
			if global_position.distance_to(boss.global_position) <= 25.0:
				queue_free()
			speed *= 1.05
			speed = minf(speed, 1000.0)

func fade_in():
	var tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(sprite, "modulate:a", 1.0, 0.4)

func _on_area_2d_body_entered(body: Node2D) -> void:
	pull = true
	caught = true
	$fabababa.monitoring = false

func reflect():
	if caught: return
	reflected = true
	rotation += PI
	timer = 0.0
