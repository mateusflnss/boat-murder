extends Node3D

@onready var nodePlayer1 = $Control/SubViewportContainer1/SubViewport/World.nodePlayer1
@onready var nodePlayer2 = $Control/SubViewportContainer1/SubViewport/World.nodePlayer2

@onready var nodeCam1 = $Control/SubViewportContainer1/SubViewport/Camera3D1
@onready var nodeCam2 = $Control/SubViewportContainer2/SubViewport/Camera3D2

func _ready():
	$Control/SubViewportContainer2/SubViewport.world_3d = $Control/SubViewportContainer1/SubViewport.world_3d
	
	nodePlayer1.nodeView.remote_path = nodeCam1.get_path()
	nodePlayer2.nodeView.remote_path = nodeCam2.get_path()
	
