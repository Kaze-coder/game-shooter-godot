extends Label

var score = 0

func on_musuh_kalah():
	score += 1
	text = str(score)
