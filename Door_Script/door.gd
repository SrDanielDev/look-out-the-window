extends Node3D

signal Lock_Door 
signal Key_Lock

@export_category("Vars")
@export var Lock := false
@export var Is_Key_Open := false
var Open := true

func _on_interect_component_interection_action():
	if Lock:
		if Is_Key_Open:
			emit_signal("Key_Lock")
		else: emit_signal("Lock_Door")
		return
	
	var Door_AP = $AnimationPlayer
	
	var Door_Tween = create_tween()
	Open = !Open
	if Open:
		Door_AP.play("Close")
		print("Tá trancado")
	else: Door_AP.play("Open")
