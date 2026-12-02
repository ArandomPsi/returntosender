extends Node2D

var moved : bool = false
var jumped : bool = false
var attacked : bool = false
var attackedtwice : bool = false
var parried : bool = false
var pogoed : bool = false

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("left") or Input.is_action_just_pressed("right"):
		moved = true
	if Input.is_action_just_pressed("up"):
		jumped = true
	if Input.is_action_just_pressed("basicattack"):
		attacked = true
		attackedtwice = true
		parried = true #temp
	if Input.is_action_just_pressed("basicattack") and Input.is_action_pressed("down"):
		pogoed = true
	
	

func conditionnumber1():
	while not moved:
		await get_tree().process_frame
	$AnimationPlayer.play("basicsno2")

func conditionnumber2():
	while not jumped:
		await get_tree().process_frame
	$AnimationPlayer.play("basicsno3")

func conditionnumber3():
	while not attacked:
		await get_tree().process_frame
	$AnimationPlayer.play("basicsno4")

func conditionnumber4():
	while not attackedtwice:
		await get_tree().process_frame
	$AnimationPlayer.play("basicsno5")

func conditionnumber5():
	while not parried:
		await get_tree().process_frame
	$AnimationPlayer.play("basicsno6")

func conditionnumber65():
	$AnimationPlayer.play("basicsno7")

#func conditionnumber6():
	#while not pogoed:
		#await get_tree().process_frame
	#$AnimationPlayer.play("basicsno7")

func conditionnumber7():
	while not pogoed:
		await get_tree().process_frame
	$AnimationPlayer.play("basicsno8")

func conditionnumber8():
	$AnimationPlayer.play("basicsno9")

func conditionnumber9():
	get_tree().change_scene_to_file("res://scenes/intro.tscn")
