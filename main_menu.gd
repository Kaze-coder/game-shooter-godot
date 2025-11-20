extends Node2D

func _on_button_main_pressed():
	get_tree().change_scene_to_file("res://game.tscn")


func _on_button_keluar_pressed():
	get_tree().quit()
