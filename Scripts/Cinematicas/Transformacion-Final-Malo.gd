extends "res://Scripts/Interaccion/Area_Interaccion.gd"

@export var dialogo2:Array;

@export var decisiones:Array = [{"Texto": "", "Valor":0},{"Texto": "", "Valor":0},{"Texto": "", "Valor":0}];

var tween:Tween;
var mati:Node;
var activo:bool;

var dialogo_node;
var eleccion_node;
var dialog_id = 0;

func _ready() -> void:
	activo = false;

func _process(_delta: float) -> void:
	if activo:
		if Input.is_action_just_pressed("accion") and Global.getEstado() == Global.ESTADO.CINEMATICA:
			#print("Cambia dialogo");
			dialogo_node.id += 1;
			if dialogo_node.id >= dialogo_node.dialogos.size():
				#print("Va a terminar");
				terminar();
			else:
				dialogo_node.cambiarDialogo();

func iniciar():
	activo = true;
	mati = get_node("%Personaje").get_node("Animacion");
	Global.comenzarCinematica();
	iniciarDialogo();

func terminar():
	if dialog_id == 0:
		await cambiarFase();
	else:
		terminarBien();
func iniciarDialogo():
	dialogo_node = load("res://Prefabs/UI/dialogo.tscn").instantiate();
	dialogo_node.init(dialogo);
	get_node("/root").add_child(dialogo_node);

func cambiarFase():
	tween = get_tree().create_tween();
	tween.tween_property(mati, "modulate", Color(1.0,1.0,1.0,0.0), 0.25);
	tween.tween_callback(comienzaCambio);

func comienzaCambio():
	tween = get_tree().create_tween();
	mati.set_sprite_frames(load("res://Sprites/Mati/Oruga_Final/Mati_Oruga_Final.tres"));
	get_node("%Personaje").set_scale(Vector3(0.95,0.95,0.95));
	tween.tween_property(mati, "modulate", Color(1.0,1.0,1.0,1.0), 0.25);
	tween.tween_callback(fade);

func fade():
	tween = get_tree().create_tween();
	var _fade = get_parent().get_node("Control/Fade");
	tween.tween_property(_fade, "modulate", Color(0.0,0.0,0.0,0.5), 0.5);
	tween.tween_callback(terminarBien);

func terminarBien():
	#if dialog_id == 0:
	#	dialogo_node.queue_free();
	#	dialog_id += 1;
	#	dialogo_node = load("res://Prefabs/UI/dialogo.tscn").instantiate();
	#	dialogo_node.init(dialogo2);
	#	get_node("/root").add_child(dialogo_node);
	#elif dialog_id == 1:
	dialogo_node.queue_free();
	#	eleccion_node = load("res://Prefabs/UI/Eleccion.tscn").instantiate();
	#	eleccion_node.init(decisiones);
	#	get_node("/root").add_child(eleccion_node);
	self.queue_free();
	Global.finalizarCinematica();

func _on_body_entered(_body: Node3D) -> void:
	iniciar();
