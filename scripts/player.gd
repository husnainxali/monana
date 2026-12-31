class_name Player
extends CharacterBody3D
@export var base_speed = 5.0
const JUMP_VELOCITY = 4.5
const BLEND_SPEED = 0.2
var last_lean = 0.0
const RUN_SPEED = 3.5
@onready var camera:Node3D = $SpringArm3D/Camera3D
@onready var anim_player: AnimationPlayer = $hero_male/AnimationPlayer
@onready var animation_tree: AnimationTree = $AnimationTree
var run_speed = 3.5
var state: BaseState = PlayerStates.IDLE
var move_input : Vector2 = Vector2.ZERO
var move_direction : Vector3 = Vector3.ZERO

func _ready() -> void:
	state.enter(self)

func change_state_to(next_state : BaseState) -> void:
	state.exit(self)
	state = next_state
	state.enter(self)

func _physics_process(delta: float) -> void:
	move_input = Input.get_vector("left", "right", "forward", "backward")
	
	move_direction = (camera.global_basis * Vector3(move_input.x, 0, move_input.y))
	move_direction = Vector3(move_direction.x, 0, move_direction.z).normalized()
	
	state.pre_update(self)
	state.update(self , delta)
	
	
func turn_to(direction : Vector3)-> void:
	if direction.length()>0:
		var yaw := atan2(-direction.x,-direction.y)
		yaw = lerp_angle(rotation.y,yaw,0.25)
		rotation.y = yaw

func get_current_speed() -> float:
	return velocity.length()

func update_velocity_using_direction(direction : Vector3 , speed:float = base_speed) -> void:
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
