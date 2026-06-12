extends Node2D

var sonidoFondo = preload("res://sounds/audioAlphonzo.ogg")

func _ready() -> void:
	Audio.stream = sonidoFondo
	Audio.play()
	
func _process(delta: float) -> void:
	if Storage.timeOut:
		Storage.estatusPause = !Storage.estatusPause
		get_tree().paused =true
		%btnStop.text = "reiniciar"

func _onBtnExit() -> void:
	 # sale de juego 
	get_tree().quit()


func _onBtnStop() -> void:
	if Storage.timeOut:
		get_tree().reload_current_scene()
		Storage.timeOut = false
		Storage.estatusPause = false
	else:
		Storage.estatusPause = !Storage.estatusPause
		 # pausa
		get_tree().paused = Storage.estatusPause
		
		if Storage.estatusPause:
			%btnStop.text = "Reanudar"
		else:
			%btnStop.text = "Pausa"
