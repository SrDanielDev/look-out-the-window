extends Node
signal Intro
func _ready():
	emit_signal("Intro")
	return
