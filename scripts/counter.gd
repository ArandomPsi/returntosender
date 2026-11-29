extends Node2D


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	var b = preload("res://scenes/damagenumber.tscn").instantiate()
	b.value = str(42 + global.player.hitcombo * 3)
	b.position = body.global_position + Vector2(randi_range(-10,10),randi_range(-10,10)) * 3
	get_tree().current_scene.add_child(b)
