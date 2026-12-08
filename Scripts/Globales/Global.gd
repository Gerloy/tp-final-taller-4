extends Node

enum ESTADO {
	NORMAL = 0,
	DIALOGO = 1,
	CINEMATICA = 2
};

var triggers:Dictionary = {"Decisiones":[]};
var estado:ESTADO;
var escena_actual:String = "mapa_general";

func comenzarDialogo(_dialogos:Array):
	await get_tree().create_timer(0.1).timeout;
	estado = ESTADO.DIALOGO;
	#Aca se va a instanciar el dialogo que va a hacer todo
	var dialogo = load("res://Prefabs/UI/dialogo.tscn").instantiate();
	dialogo.init(_dialogos);
	get_node("/root").add_child(dialogo);

func finalizarDialogo():
	await get_tree().create_timer(0.1).timeout;
	estado = ESTADO.NORMAL;

func comenzarCinematica():
	estado = ESTADO.CINEMATICA;

func finalizarCinematica():
	await get_tree().create_timer(0.1).timeout;
	estado = ESTADO.NORMAL;

func getEstado():
	return estado;

func agregarDecision(_val:int):
	triggers["Decisiones"].append(_val);

func cambiarMapa(_map):
	#var personaje:Node = get_node("/root/"+escena_actual+"/Personaje");
	#get_node("/root/"+escena_actual).remove_child(personaje);
	var node = load("res://Scenes/"+_map+".tscn").instantiate();
	escena_actual = _map;
	await get_tree().change_scene_to_node(node);
	#node.init(personaje);
