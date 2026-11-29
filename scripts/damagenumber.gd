extends Node2D
var value : String
func _ready() -> void:
	$Label.text = value
	var oglabelpos : Vector2 = $Label.position
	var tween = create_tween()
	tween.tween_property($Label,"position",oglabelpos + Vector2(randi_range(-5,5),-5),0.8).set_trans(Tween.TRANS_CUBIC)
	tween.parallel().tween_property($Label,"self_modulate:a",0.0,0.4).set_delay(0.4).set_trans(Tween.TRANS_CUBIC)
