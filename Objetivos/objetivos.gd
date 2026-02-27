extends Control

@export var Text_Objetivos : Label
@export var Text_Obj := ""
@export var timer : Timer


func _process(delta):
	Text_Objetivos.text = str(Text_Obj)
	if !Text_Objetivos.text == "":
		timer.start()
		


func _on_dialogic_component_end_mensagem():
	Text_Obj = "Objetivo ache a vassoura e limpe a casa"


func _on_timer_timeout():
	print("Opá")
	Text_Objetivos.text = ""
