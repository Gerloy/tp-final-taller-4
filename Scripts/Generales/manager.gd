extends Node3D

var pj:Node;

func _ready() -> void:
	var tween = get_tree().create_tween();
	tween.tween_property($Control/Fade,"modulate",Color(0,0,0,0),1);

func init(_pj:Node):
	pass
	#pj = _pj;

func _process(_delta: float) -> void:
	pass


func _on_tree_entered() -> void:
	pass
	#self.add_child(pj);
	#pj.set_global_position(get_node("Spawnear_PJ").get_global_position());
	#pj.set_rotation(get_node("Spawnear_PJ").get_rotation());


func _on_child_entered_tree(node: Node) -> void:
	pass
	#if node == pj:
	#	pj.set_global_position(get_node("Spawnear_PJ").get_global_position());
	#	pj.set_rotation(get_node("Spawnear_PJ").get_rotation());
