extends Node

var dialogo;
var eleccion;
@export var valor:Dictionary;
@export var map:String;
var activo:bool;

func _ready() -> void:
	activo = false;


func _process(_delta: float) -> void:
	if activo:
		if Input.is_action_just_pressed("accion") and Global.getEstado() == Global.ESTADO.CINEMATICA:
			dialogo.id += 1;
			if dialogo.id >= dialogo.dialogos.size():
				terminar();
			else:
				dialogo.cambiarDialogo();

func iniciar():
	activo = true;
	var dia = $Area3D.dialogo;
	Global.comenzarCinematica();
	dialogo = load("res://Prefabs/UI/dialogo.tscn").instantiate();
	dialogo.init(dia);
	get_node("/root").add_child(dialogo);

func terminar():
	if dialogo != null:
		dialogo.queue_free();
		eleccion = load("res://Prefabs/UI/Eleccion_Mapa.tscn").instantiate();
		eleccion.init(valor,map);
		get_node("/root").add_child(eleccion);
		#self.queue_free();
