extends Area2D

var kecepatan = 1000

var jarak_maksimal = 11500
var jarak_saat_ini = 0

func _physics_process(delta):
	var arah = Vector2.RIGHT.rotated(self.rotation)
	self.position += arah * kecepatan * delta
	
	jarak_saat_ini += kecepatan * delta
	if jarak_saat_ini > jarak_maksimal:
		queue_free()


func _on_body_entered(body):
	queue_free()
	if body.has_method("kena_serangan"):
		body.kena_serangan()
