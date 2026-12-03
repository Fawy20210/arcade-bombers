extends AnimatableBody2D

var normalTurn;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	normalTurn = rotation;
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("Right"):
		#rotate(PI/4);
		
		rotation = move_toward(rotation,normalTurn+PI/4,10*delta);
	else:
		rotation = move_toward(rotation,normalTurn,10*delta);
		#rotation = normalTurn;
		pass
		
