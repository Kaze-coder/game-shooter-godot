extends CharacterBody2D

@export var inGame = true

var kecepatan = 350 

var darah = 2

var pemain

signal musuh_kalah
var textScore

func _ready():
	if inGame == true:
		textScore = get_node("/root/Game/ui/Score/Control/TextScore")
		musuh_kalah.connect(textScore.on_musuh_kalah)
		pemain = get_node("/root/Game/Pemain")
	
	$Slime.play_walk()

func _physics_process(_delta):
	if inGame == true:
		var arah = global_position.direction_to(pemain.global_position)
		velocity = arah * kecepatan
		move_and_slide()
	
	
func kena_serangan():
	darah -= 1 
	
	$Slime.play_hurt()
	
	if darah <= 0:
		musuh_kalah.emit()
		queue_free()
		var scene_ledakan = preload("res://smoke_explosion/smoke_explosion.tscn")
		var duplikasi_ledakan = scene_ledakan.instantiate()
		duplikasi_ledakan.global_position = global_position
		get_parent().add_child(duplikasi_ledakan)
	
