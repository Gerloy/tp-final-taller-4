extends Node
@export var mapa_chng:String;
var decision:Dictionary;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func init(_decision:Dictionary,_mapa:String):
	decision = _decision;
	mapa_chng = _mapa;
	$Fondo/Button.text = decision["Texto"];
	$Fondo/Button2.text = "No ir";

func terminar(_id:int):
	if Global.getEstado() == Global.ESTADO.CINEMATICA:
		Global.finalizarCinematica();
	elif Global.getEstado() == Global.ESTADO.DIALOGO:
		Global.finalizarDialogo();
	if _id == 0:
		Global.agregarDecision(decision["Valor"]);
		self.queue_free();
		Global.cambiarMapa(mapa_chng);
	else:
		self.queue_free();



func _on_button_pressed() -> void:
	terminar(0);
func _on_button_2_pressed() -> void:
	terminar(1);
func _on_button_3_pressed() -> void:
	terminar(2);
