extends Node2D

func munculkan_musuh():
	var duplikasi_musuh = preload("res://musuh.tscn").instantiate()
	%PathFollow2D.progress_ratio = randf()
	duplikasi_musuh.global_position = %PathFollow2D.global_position
	add_child(duplikasi_musuh)

func munculkan_powerup():
	var duplikasi_powerup = preload("res://PowerUp.tscn").instantiate()
	%PathFollow2D.progress_ratio = randf()
	duplikasi_powerup.global_position = %PathFollow2D.global_position
	add_child(duplikasi_powerup)

func _on_timer_timeout():
	munculkan_musuh()

	
func _on_pemain_darah_habis():
	$LayarGameOver.visible = true
	get_tree().paused = true
	

func _ready():
	var musuh = get_node("musuh")  # ganti dengan path musuh
	musuh.inGame = true


func _on_button_keluar_pressed():
	get_tree().quit()


func _on_button_main_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_timer_powerup_timeout():
	munculkan_powerup()


func _on_button_lanjut_pressed():
	get_tree().paused = false
	$LayarPause.visible = false

func _input(event):
	if event.is_action_pressed("Pause"):
		get_tree().paused = true
		$LayarPause.visible = true
