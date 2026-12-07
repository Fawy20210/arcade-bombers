extends Area2D


var MaxLeft = -128;
var MaxRight = 128;
var StartPosition;
var MoveRight = true;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	StartPosition=position;
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(MoveRight):
		position.x=move_toward(position.x,StartPosition.x+MaxRight,delta*10);
	else:
		position.x=move_toward(position.x,StartPosition.x+MaxLeft,delta*10);
		
	



func _on_body_entered(body: Node2D) -> void:
	Globals.points+=1;
	#Play destruction animation
	queue_free();
	pass # Replace with function body.
