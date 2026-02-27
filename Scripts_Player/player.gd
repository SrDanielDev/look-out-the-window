extends CharacterBody3D

#definir classe
class_name Player

signal Moviment (Speed, delta)

signal Camera  (Sensivity, event)


@export_category("Settings")

@export var Speed := 5.0
@export var Sensivity := 0.8

@export_category("Pause_Moviment")

@export var Moviment_Pause := false
@export var Sensivity_Pause := false



func _physics_process(delta):
	if !is_on_floor():
		velocity.y -= ProjectSettings.get_setting("physics/3d/default_gravity") * delta
	
	if Sensivity_Pause:
		return
	emit_signal("Moviment", Speed, delta)
	
	move_and_slide()
	
func _input(event : InputEvent):
	
	if !event && Moviment_Pause:
		return
	
	if event is InputEventMouseMotion:
		emit_signal("Camera", Sensivity, event)
