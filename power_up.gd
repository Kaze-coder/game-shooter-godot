extends Area2D

var Pemain

var angka_acak = randi_range(1,3)

func _on_body_entered(body):
	Pemain = body
	var duplikasi_power_up_text = preload("res://nama_power_up.tscn").instantiate()
	duplikasi_power_up_text.global_position = global_position
	get_parent().add_child(duplikasi_power_up_text)
	var power_up_text = duplikasi_power_up_text.get_node("Label")
	
	if angka_acak == 1:
		percepat_gerakan()
		power_up_text.text = "Kecepatan++"
	elif angka_acak == 2:
		tambah_darah()
		power_up_text.text = "Darah++"
	elif angka_acak == 3:
		percepat_tembakan()
		power_up_text.text = "Tembakan++"
		
	$AnimationPlayer.play("DiAmbil")
	$DurasiPowerUp.start()
	
func percepat_gerakan():
	Pemain.kecepatan_gerak = 1000.0
	
func tambah_darah():
	if Pemain.darah < 100:
		Pemain.darah += 10
		Pemain.perbarui_darah()

func percepat_tembakan():
	Pemain.pistol.get_node("WaktuPemainTembak").wait_time = 0.1


func _on_durasi_power_up_timeout():
	if angka_acak == 1:
		Pemain.kecepatan_gerak = 600.0
	elif angka_acak == 3:
		Pemain.pistol.get_node("WaktuPemainTembak").wait_time = 0.2
	
	queue_free()
