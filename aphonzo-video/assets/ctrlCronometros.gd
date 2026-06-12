extends Label

var timeTotal = 10

func _ready() -> void:
	text = str(timeTotal)

func _process(delta: float) -> void:
	if Storage.timeOut:
		$Timer.stop()
		
#dectecta el avance del cronometro
func _onModificaTime() -> void:
	timeTotal = timeTotal -1
	text = str(timeTotal)
	if timeTotal <= 0:
		Storage.timeOut = true
