extends Area2D



func _on_body_entered(body: Node2D) -> void:
	var b = load("res://scenes/parysound.tscn").instantiate()
	get_tree().current_scene.add_child(b)
	if body.has_method("reflect"):
		
		body.reflect()
		
		
	else:
		body.velocity += global_transform.x * 800
		body.damage(1 + global.player.hitcombo/2)
		
		if get_parent().has_method("fabababa"):
			get_parent().fabababa()
		
		#hitstop and stuff
		var c = preload("res://scenes/hitstop.tscn").instantiate()
		c.time = 0.05
		get_tree().current_scene.add_child(c)
		
		
	
	global.player.velocity = global_transform.x * -600
	global.player.camerashake += 12
	global.player.spawnparry((body.global_position + global_position) / 2)
