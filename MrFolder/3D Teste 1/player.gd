extends CharacterBody3D

var varSpeed = 100
var varFriction = 0.8

var varJumpStrength = 5

var varGravity = 10
var varMaxYSpeed = 10

var varTurnSpeed = 6

@export var varHatColor = Color()

@onready var nodeView = $View

@export var keyW = KEY_W
@export var keyA = KEY_A
@export var keyS = KEY_S
@export var keyD = KEY_D
@export var keyQ = KEY_Q
@export var keyE = KEY_E
@export var keySpace = KEY_SPACE

func _ready():
	$body/hat.material_override.albedo_color = varHatColor

func _process(delta):
	velocity -= delta * (transform.basis.z * (int(Input.is_key_pressed(keyW)) - int(Input.is_key_pressed(keyS)) ) * varSpeed)
	velocity -= delta * (transform.basis.x * (int(Input.is_key_pressed(keyA)) - int(Input.is_key_pressed(keyD)) ) * varSpeed)
	
	rotation.y += delta* ( (int(Input.is_key_pressed(keyQ)) - int(Input.is_key_pressed(keyE)) )  * varTurnSpeed )
	
	if !is_on_floor():
		velocity.y -= delta * varGravity
	else:
		velocity.y = 0
		if Input.is_key_pressed(keySpace):
			velocity.y = varJumpStrength
	
	move_and_slide()
	velocity *= Vector3(varFriction,1,varFriction)
