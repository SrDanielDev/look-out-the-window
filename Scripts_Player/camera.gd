extends Node


var Can = 0.0


func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _on_player_camera(Sensivity, event):
	var Player_Obj : Player = get_parent()
	
	if !Player_Obj:
		return
		
	Player_Obj.rotate_y(deg_to_rad(-event.relative.x * Sensivity))
	
	Can -= event.relative.y * Sensivity
	Can = clamp(Can, -80.0, 60.0)
	
	var Camera = $"../Head/Camera"
	
	Camera.rotation_degrees.x = Can
