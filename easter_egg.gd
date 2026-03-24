extends Node3D

func _ready() -> void:
	$CSGCombiner3D2.visible = false

func _process(delta: float) -> void:
	if get_tree().get_nodes_in_group("bolas").size() <= 0:
		$CSGCombiner3D2.visible = true
