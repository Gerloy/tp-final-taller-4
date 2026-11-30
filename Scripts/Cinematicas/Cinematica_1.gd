extends "res://Scripts/Interaccion/Area_Interaccion.gd"

var dialogo_node;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("accion") and Global.getEstado() == Global.ESTADO.CINEMATICA:
		dialogo_node.id += 1;
		if dialogo_node.id >= dialogo_node.dialogos.size():
			#dialogo_node.terminar();
			terminar();
		else:
			dialogo_node.cambiarDialogo();
	pass
	pass

func iniciar():
	Global.comenzarCinematica();
	$Personaje.set_visible(true);
	dialogo_node = load("res://Prefabs/UI/dialogo.tscn").instantiate();
	dialogo_node.init(dialogo);
	get_node("/root").add_child(dialogo_node);

func terminar():
	Global.finalizarCinematica();
	dialogo_node.queue_free();
	self.queue_free();


func _on_body_entered(_body: Node3D) -> void:
	if _body.name == "personaje":
		iniciar();
		#Global.comenzarDialogo(dialogo);
		#self.queue_free();
	print(_body.name);
	pass # Replace with function body.
