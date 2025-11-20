extends Area2D

func _physics_process(_delta):
	var musuh_di_area = get_overlapping_bodies()
	
	if musuh_di_area.size() > 0:
		var target_musuh = musuh_di_area.front()
		look_at(target_musuh.global_position)
		
func tembak():
	var scene_peluru = preload("res://peluru.tscn")
	var duplikasi_peluru = scene_peluru.instantiate()
	duplikasi_peluru.global_position = %PosisiKeluarPeluru.global_position
	duplikasi_peluru.global_rotation= %PosisiKeluarPeluru.global_rotation
	%PosisiKeluarPeluru.add_child(duplikasi_peluru)
	

	
	
	
	
	
	
	
	


func _on_waktu_pemain_tembak_timeout():
	tembak()
