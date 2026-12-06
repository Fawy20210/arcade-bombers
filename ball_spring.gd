extends AnimatableBody2D


var basePosition;
var MaxOffset = 80;
var curretnOffset = 0;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	basePosition = position;
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(Input.is_action_pressed("Down")):
		curretnOffset = move_toward(curretnOffset,MaxOffset,5*(MaxOffset+1-curretnOffset)*delta);
		position = basePosition-Vector2.UP.rotated(rotation)*curretnOffset;
	else:
		curretnOffset = move_toward(curretnOffset,0,20*curretnOffset*delta);
		position = basePosition-Vector2.UP.rotated(rotation)*curretnOffset;
		
