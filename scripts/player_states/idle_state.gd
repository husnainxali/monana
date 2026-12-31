class_name IdleState
extends BaseState



func enter(player : Player) -> void:
	player.animation_tree.set("parameters/movement/transition_request","idle")



func exit(player : Player)-> void:
	pass
	
func pre_update(player : Player) -> void:
	var direction = player.get_move_input()
	if not player.is_on_floor():
		player.change_state_to(PlayerStates.FALL)
	elif direction.length > 0.0:
		player.change_state_to(PlayerStates.WALK)
	elif Input.is_action_just_pressed("ui_accept"):
		player.change_state_to(PlayerStates.JUMP)
	

	
