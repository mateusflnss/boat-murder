extends CharacterBody2D

@export var varTarget = self

@onready var varFootTarget1 = $Foot1Target
@onready var varFoot1 = $Foot1

var varFootMoving := false
#ADICIONAR O CODIGO DO PE ANDAR UM POR VEZ E ANDAR ATE A POSICAO EXATA 

var varFootDistance = 16
var varFootSpeed = 10

var varFriction = .9
var varSpeed = 10

func funcWalk(iTargetPosition):
	rotation += angle_difference(rotation, global_position.angle_to_point(iTargetPosition)) / 10
	
	velocity += transform.x * varSpeed
	
	velocity *= varFriction
	
	move_and_slide()

func funcFeet(iFoot, iFootTarget):
	iFoot.z_index = z_index
	
	if iFoot.global_position.distance_to(iFootTarget.global_position) >= varFootDistance:
		iFoot.global_position -= (iFoot.global_position - iFootTarget.global_position) / varFootSpeed

func _process(_delta):
	if $wake_range.has_overlapping_bodies():
		for iChild in $wake_range.get_overlapping_bodies():
			if iChild.is_in_group("groupDwarves"):
				if global_position.distance_to(iChild.global_position) < global_position.distance_to(varTarget.global_position) or varTarget == self:
					varTarget = iChild
	
	if varTarget != self:
		funcWalk(varTarget.global_position)
		funcFeet(varFoot1, varFootTarget1)
