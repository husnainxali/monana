extends AudioStreamPlayer3D
@onready var player: CharacterBody3D = get_parent()

func play_footstep() -> void:
	if not player.is_on_floor():
		return
		
	for index in player.get_slide_collision_count():
		var col := player.get_slide_collision(index)
		if col.get_normal() == player.get_floor_normal():
			var collider := col.get_collider()
			if collider is WorldSounds:
				var info := collider as WorldSounds
				stream = info.footstep_sounds
				break
	play()
