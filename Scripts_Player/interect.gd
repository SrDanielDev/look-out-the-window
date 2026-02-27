extends Node

@export var Ray_Cast : RayCast3D


func _physics_process(delta):
	Interect()

func Interect():
	if !Ray_Cast.is_colliding():
		Global.Interect = false
		return
		
	Global.Interect = true
	
	if Input.is_action_just_pressed("E"):
		var Get_Collider = Ray_Cast.get_collider()
		
		if !Get_Collider:
			return
			
		if !Get_Collider.has_method("Action"):
			return
				
		var Distance = Ray_Cast.global_transform.origin.distance_to(Ray_Cast.get_collision_point())
		if Distance > 2:
			return
			
		print("Oi cara")
		Get_Collider.Action()
		
