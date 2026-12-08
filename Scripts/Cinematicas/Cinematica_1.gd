extends "res://Scripts/Interaccion/Area_Interaccion.gd"

var tween:Tween;
var activo:bool;

var dialogo_node;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	activo = false;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if activo:
		if Input.is_action_just_pressed("accion") and Global.getEstado() == Global.ESTADO.CINEMATICA:
			dialogo_node.id += 1;
			if dialogo_node.id >= dialogo_node.dialogos.size():
				terminar();
			else:
				dialogo_node.cambiarDialogo();

func iniciar():
	Global.comenzarCinematica();
	tween = get_tree().create_tween();
	$Personaje.set_visible(true);
	tween.tween_property($Personaje, "modulate", Color(1.0,1.0,1.0,1.0), 0.5);
	tween.tween_callback(iniciarDialogo);


func terminar():
	tween = get_tree().create_tween();
	tween.tween_property($Personaje, "modulate", Color(1.0,1.0,1.0,0.0), 0.5);
	tween.tween_callback(terminarTodo);

func terminarTodo():
	Global.finalizarCinematica();
	dialogo_node.queue_free();
	self.queue_free();

func iniciarDialogo():
	activo = true;
	dialogo_node = load("res://Prefabs/UI/dialogo.tscn").instantiate();
	dialogo_node.init(dialogo);
	get_node("/root").add_child(dialogo_node);


func _on_body_entered(_body: Node3D) -> void:
	if _body.name == "personaje":
		iniciar();
