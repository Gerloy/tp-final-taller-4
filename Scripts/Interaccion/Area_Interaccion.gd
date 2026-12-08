extends Node3D

@export var label = "Dialogo-scripteado"
@export var dialogo:Array;
@export var trigger:Dictionary;

#var activado;

func _on_body_entered(_body: Node3D) -> void:
	if _body.name == "personaje" and self.label == "Dialogo-scripteado":
		iniciar();
	pass # Replace with function body.

func iniciar():
	get_parent().iniciar();
	#Global.comenzarDialogo(dialogo);
	#self.queue_free();
	pass
