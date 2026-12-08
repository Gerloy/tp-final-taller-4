extends Node

var decisiones:Array;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func init(_decisiones:Array):
	decisiones = _decisiones;
	$Fondo/Button.text = decisiones[0]["Texto"];
	$Fondo/Button2.text = decisiones[1]["Texto"];
	$Fondo/Button3.text = decisiones[2]["Texto"];

func terminar(_id:int):
	Global.agregarDecision(decisiones[_id]["Valor"]);
	if Global.getEstado() == Global.ESTADO.CINEMATICA:
		Global.finalizarCinematica();
	elif Global.getEstado() == Global.ESTADO.DIALOGO:
		Global.finalizarDialogo();
	self.queue_free()

func _on_button_pressed() -> void:
	terminar(0);
func _on_button_2_pressed() -> void:
	terminar(1);
func _on_button_3_pressed() -> void:
	terminar(2);
