extends SpringArm3D

var camera  : Camera3D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	camera = get_node("Camera3D")
	spring_length = camera.position.z


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
