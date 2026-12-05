extends Node2D

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("reset_puzzle"):
		get_tree().call_group("stones", "reset")
