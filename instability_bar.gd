extends HScrollBar

var is_dragging: bool = false
var decline_speed: float = 0.1



# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if !is_dragging:
		value += decline_speed



func _on_mouse_entered():
	is_dragging = true


func _on_mouse_exited():
	is_dragging = false
