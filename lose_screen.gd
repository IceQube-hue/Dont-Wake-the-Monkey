extends Control

@onready var label = $Label
@onready var lose_screen = $"lose screen"
@onready var lose_sound = $"lose screen/ColorRect/AudioStreamPlayer2D"

# Called when the node enters the scene tree for the first time.
func _ready():
	label.text = "Score - " + str(Global.score)
	lose_screen.show()
	lose_sound.play()
	await get_tree().create_timer(1).timeout
	lose_screen.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_play_pressed():
	get_tree().change_scene_to_file("res://title_screen.tscn")


func _on_play_3_pressed():
	get_tree().quit()
