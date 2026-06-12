extends TextureProgressBar

func _ready() -> void:
	max_value = 100
	
func  _process(delta: float) -> void:
	value = Storage.levelDamage
