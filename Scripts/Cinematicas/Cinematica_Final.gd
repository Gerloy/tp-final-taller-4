extends Node3D

var mati;
var dialogos:Array;
var tween :Tween;
@export var dialogo_ui:Node;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mati = $Mati;
	dialogos = [
		"Mati: Mejor así. Mejor no veo a nadie y no me joden."
	];
	dialogo_ui = load("res://Prefabs/UI/dialogo.tscn").instantiate();
	dialogo_ui.init(dialogos);
	self.add_child(dialogo_ui);
	Global.estado = Global.ESTADO.DIALOGO;
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	Global.estado = Global.ESTADO.DIALOGO;
	if !dialogo_ui:
		#mati.get_node("Animacion").play("caminata");
		#mati.get_node("Animacion").flip_h = true;
		#var objetivo = $Marker3D.get_global_position();
		#mati.global_position = mati.global_position.move_toward($Marker3D.get_global_position(),2*_delta);
		#await get_tree().create_timer(1).timeout;
		tween = get_tree().create_tween();
		tween.tween_property($Control/Fade,"modulate",Color(0,0,0,1),1);
		tween.tween_callback(terminar);

func terminar():
	Global.estado = Global.ESTADO.NORMAL;
	get_tree().quit();
	#var node = load("res://Scenes/mapa_general.tscn").instantiate();
	#get_tree().change_scene_to_node(node);
