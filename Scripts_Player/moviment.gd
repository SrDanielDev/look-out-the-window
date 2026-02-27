extends Node

@export_category("Head_Boobing")
@export var Speed_Boobing = 8.0
@export var Boobing_Amount = 0.05

var Boobing_Time := 0.0
var original_Position := Vector3.ZERO

func _ready():
	$"../Mesh_Instance".queue_free()
	
func _physics_process(delta):
	var Player_Obj := get_parent()
	Head_Boob(Player_Obj, delta)

func _on_player_moviment(Speed, delta):
	var Player_Obj := get_parent()
	var Direction := Input.get_vector("A", "D", "W", "S")
	var direct = (Player_Obj.transform.basis * Vector3(Direction.x, 0, Direction.y)).normalized()
	
	var Speed_Now = Speed
	
	var Sp = Speed_Now * direct
	if !Player_Obj:
		return
		
	if !Direction:
		Player_Obj.velocity.x = 0
		Player_Obj.velocity.z = 0
		return
		
	if Sp:
		Player_Obj.velocity.x = Sp.x
		Player_Obj.velocity.z = Sp.z
		
		
func Head_Boob(Pl : Player, delta):
	var Head = $"../Head"
	var h_v = Vector2(Pl.velocity.x, Pl.velocity.y).length()
	
	if Pl.is_on_floor() && h_v > 0.1:
		Boobing_Time += delta * Speed_Boobing
		Head.position.y = original_Position.y + sin(Boobing_Time) * Boobing_Amount
	else:
		Head.position.y = lerp(Head.position.y, original_Position.y, delta * 5)
		Boobing_Time = 0
	
	
	
