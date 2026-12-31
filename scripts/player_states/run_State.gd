class_name RunState
extends BaseState

func pre_update(player : Player) -> void:
	var current_speed  := player.get_current_speed()
	if current_speed < player.run_speed:
		player.change_state_to(PlayerStates.WALK)

func enter(player : Player) -> void:
	player.animation_tree.set("parameters/movement/transition_request","run")
	var direction = player.get_move_input()
	player.updat_velocity_using_direction(direction)
	player.move_and_slide()
	player.turn_to(direction)
	var lean  := direction.dot(player.global_basis.x)
	player.last_lean = lerpf(player.last_lean,lean,0.3)
	player.animation_tree.set("parameters/run_lean/add_amount",player.last_lean)
