extends Area2D


func _onFinishExplosion() -> void:
	queue_free()
