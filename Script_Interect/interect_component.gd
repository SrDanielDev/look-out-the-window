extends Area3D

class_name Interect_Component

signal Interection_Action

@export var One_Used := false
@export var Disable := false

func _ready():
	$Mesh_Instance.queue_free()



func Action():
	if !Disable:
		if One_Used:
			emit_signal("Interection_Action")
			queue_free()
		else:
			emit_signal("Interection_Action")
	else: return
