extends Node

signal player_initialized

var player

func _process(delta: float) -> void:
	if not player:
		initialize_player()
		return
		
func initialize_player():
	player = get_tree().get_root().get_node("/root/World/Player")
	if not player:
		return
		
	emit_signal("player_initialized", player)
