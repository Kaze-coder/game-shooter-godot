extends CharacterBody2D

signal darah_habis

var kecepatan_gerak = 500.0

var darah = 100.0

@onready var pistol = $pistol

func _ready():
	perbarui_darah()

func _physics_process(delta):
	var arah = Input.get_vector("move_left", "move_right",  "move_up",  "move_down")
	velocity = arah * kecepatan_gerak
	move_and_slide()
	
	
	if velocity.length() > 0:
		$HappyBoo.play_walk_animation()
	else:
		$HappyBoo.play_idle_animation()
	var musuh_di_area = %AreaPemainTerluka.get_overlapping_bodies()
	var kena_serangan = 20.0
	
	if musuh_di_area.size() > 0:
		darah -= kena_serangan * musuh_di_area.size() * delta
		perbarui_darah()
		if darah <= 0:
			darah_habis.emit()
	
func perbarui_darah():
	$ProgressBar.value = darah
	
	
