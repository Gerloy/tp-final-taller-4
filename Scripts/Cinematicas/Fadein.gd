extends Node


func _ready() -> void:
	var tween = get_tree().create_tween();
	tween.tween_property($Control/Fade,"modulate",Color(0,0,0,0),1);

func _process(_delta: float) -> void:
	pass
