extends Control

signal End_Mensagem
signal Intro_Mensagem

@export_category("Objects")
@export var Label_Dialogic : Label
@export var Timer_Dialogic : Timer

@export_category("Vars")
@export var Dialogic := ["Olá mundo", "ele esta lindo não?"]
@export var Index_Text = 0
@export var Is_Dialogic := true


func _process(delta):
	Skip_Text()
	if Global.Dustys == 0:
		Intro_Text()


func Clean_Text():
	var Tween_Cr := create_tween()
	Tween_Cr.tween_property(Label_Dialogic, "visible_ratio", 0, 0.3)
	Index_Text = 0

func Animation_Text():
	if Index_Text < Dialogic.size() && Is_Dialogic:
			var Tween_Cr := create_tween()
			Tween_Cr.tween_property(Label_Dialogic, "visible_ratio", 0, 0.3)
			Label_Dialogic.text = str(Dialogic[Index_Text])
			Tween_Cr.tween_property(Label_Dialogic, "visible_ratio", 1, 0.3)
	else: End_Text()

	
func Intro_Text():
	Is_Dialogic = true
	if Dialogic.is_empty() && Is_Dialogic:
		return
	Label_Dialogic.visible = true
	emit_signal("Intro_Mensagem")
	Animation_Text()
	
func Skip_Text():
	if Input.is_action_just_pressed("Q"):
		Index_Text += 1
		Timer_Dialogic.start()
		Animation_Text()
	
func End_Text():
	emit_signal("End_Mensagem")
	var Tween_Cr := create_tween()
	Tween_Cr.tween_property(Label_Dialogic, "visible_ratio", 0, 0.3)
	
	Index_Text = 0
	Is_Dialogic = false


func _on_door_lock_door():
	Intro_Text()


func _on_timer_timeout():
	Index_Text += 1
	Timer_Dialogic.start()
	Animation_Text()
	
func _on_door_key_lock():
	Intro_Text()
#Eu estou aqui por que?

func _on_intro_intro():
	Intro_Text()
