extends Node2D

@onready var nodeP1 = $HBoxContainer/SubViewportContainer/SubViewport/Mapa.nodePlayer1
@onready var nodeP2 = $HBoxContainer/SubViewportContainer/SubViewport/Mapa.nodePlayer2

@export var nodeCam1 = Node
@export var nodeCam2 = Node


func _ready():
	$HBoxContainer/SubViewportContainer2/SubViewport.world_2d = $HBoxContainer/SubViewportContainer/SubViewport.world_2d

func _process(_delta):
	nodeCam1.global_position -= (nodeCam1.global_position - nodeP1.global_position) / 10
	nodeCam2.global_position -= (nodeCam2.global_position - nodeP2.global_position) / 10
