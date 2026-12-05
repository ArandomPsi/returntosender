extends Node2D

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("basicattack"):
		$"1".emitting = true
		await get_tree().create_timer(1.2).timeout
		$"3".emitting = true
		await $"1".finished
		$"2".emitting = true
		
