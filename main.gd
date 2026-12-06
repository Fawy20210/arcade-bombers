extends Node

@export var ball : PackedScene;
@export var marker : Marker2D;

func spawnBall():
	var b = ball.instantiate();
	b.position = marker.position;
	add_child(b);
	
