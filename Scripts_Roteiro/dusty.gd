extends Sprite3D

var n = 1
var Dusty = 5
func _on_interect_component_interection_action():
	if Global.Boorol:
		Dusty -= n
		print("Sujeira " + str(Dusty))
		visible = false
	
