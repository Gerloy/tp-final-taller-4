extends Node

@export var repetible:bool;

func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

func iniciar():
	var dialogo = $Area3D.dialogo;
	Global.comenzarDialogo(dialogo);
	if !repetible:
		$Area3D.queue_free();
