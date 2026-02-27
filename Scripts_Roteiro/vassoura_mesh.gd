extends MeshInstance3D




func _on_interect_component_interection_action():
	Global.Boorol = true
	queue_free()
