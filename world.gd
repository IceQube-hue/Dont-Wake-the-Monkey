extends Node2D

@onready var crank = $crank
@onready var progress_bar = $ProgressBar
@onready var mode_text = $mode
@onready var instability_bar = $"instability bar"
@onready var timer = $Timer
@onready var bar_color: StyleBoxFlat = $ProgressBar.get_theme_stylebox("fill")
@onready var head = $Monkey/head
@onready var eyes = $Monkey/eyes
@onready var crank_sprite = $crank/AnimatedSprite2D
@onready var click = $crank/AudioStreamPlayer2D
@onready var score = $score



var energy: float = 50
var mode: String = "green"
var crank_energy: float = 5
var crank_energy_min: float = 5
var crank_energy_max: float = 5
var f: int = 0


# Called when the node enters the scene tree for the first time.
func _ready():
	randomize_time()
	Global.score = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	progress_bar.value = energy
	mode_text.text = mode
	score.text = "Score: " + str(Global.score)
	
	crank_energy = randf_range(crank_energy_min, crank_energy_max)
	
	
	
	if mode == "green":
		energy += 0.2
		bar_color.bg_color = Color.LIME_GREEN
		head.frame = 1
		
	if mode == "red":
		energy -= 0.2
		bar_color.bg_color = Color.RED
		head.frame = 0
		
	
	crank_energy_max = (instability_bar.value/10) + 5
	crank_energy_min = 5 - (instability_bar.value/20)
	
	
	
	if energy >= 100 or energy <= 1:
		death()
	


func _on_crank_pressed():
	if mode == "green":
		energy -= crank_energy
	if mode == "red":
		energy += crank_energy
	
	
	if f > 3: f = 0
	
	crank_sprite.frame = f
	f += 1
	
	click.pitch_scale = randf_range(0.8, 1.2)
	click.play()
	
	Global.score += 15
	if energy >= 75 or energy <= 25:
		Global.score += 30
	


func _on_timer_timeout():
	randomize_time()
	
	if mode == "green":
		mode = "red"
	elif mode == "red":
		mode = "green"

func randomize_time():
	timer.wait_time = randi_range(2, 10)
	


func death():
	get_tree().change_scene_to_file("res://lose_screen.tscn")
