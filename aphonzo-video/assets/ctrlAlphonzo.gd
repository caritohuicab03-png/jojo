extends CharacterBody2D

@onready var alphonzo = $body
var direction = 0
var speed = 0
var gravity = 500
var jumpPower = 500
var getDamage = false

var sonidoElectriclo = preload("res://sounds/electricidad.wav")
var sonidoDing = preload("res://sounds/ding.wav")
var iconCoin = preload("res://img/coin.png")

#spawn
@onready var spawnMonedas = preload("res://assets/AnimacionMonedas.tscn")

func _physics_process(delta: float) -> void:
	if getDamage:
		if direction > 0:
			position.x -= 5
		else:
			position.x += 5
		alphonzo.play("damage")
	else:
		if is_on_floor():
			moveOnFloor()
		else:
			moveOnAir(delta)
		move_and_slide()

#Controla los movimientos del personaje en el piso	
func moveOnFloor():
	if Input.is_action_pressed("WalkR"):
		walking(1, false)
	elif Input.is_action_pressed("WalkL"): 
		walking(-1, true)
	else:
		jumping()
		alphonzo.play("idle")
		direction = 0
		speed = 0
	velocity.x = speed * direction

#Hacr caminar al personaje
func walking(dir, flip):
	if Input.is_action_pressed("RunAction"):
		speed = 350
		alphonzo.play("run")
	else:
		alphonzo.play("walk")
		speed = 250
	direction = dir
	alphonzo.flip_h = flip
	jumping()

#funcion que ejecuta un salto
func jumping():
	if Input.is_action_just_pressed("Jump"):
		velocity.y -= jumpPower
		
#Controla los movimientos del personaje en el aire
func moveOnAir(delta):
	alphonzo.play("jump")
	alphonzo.flip_h = Input.is_action_pressed("WalkL")
	if Input.is_action_pressed("WalkR"):
		direction = 1
		speed = 280
	elif Input.is_action_pressed("WalkL"):
		direction = -1
		speed =280
	else:
		speed = 0
	velocity.x = speed * direction
	velocity.y += gravity * delta


#Cuando la animacion finalice
func _finishDamage() -> void:
	if alphonzo.animation == "damage":
		getDamage = false

func _choqueObjeto(area: Area2D) -> void:
	if area.name == "Circuit":
		Efx1.stream = sonidoElectriclo
		Efx1.play()
		Storage.levelDamage += 10
		getDamage = true
	elif area.name == "Bateria":
		Efx1.stream = sonidoDing
		Efx1.play()
		Storage.levelDamage -=5
		if Storage.levelDamage < 0:
			Storage.levelDamage = 0
		area.queue_free()
	elif area.is_in_group("coin"):
		#spawneamos la animacion
		var animacion = spawnMonedas.instantiate()
		animacion.global_position = area.get_global_position()
		get_tree().get_root().add_child(animacion)
		
		var icono = TextureRect.new()
		icono.texture = iconCoin
		%contenedor.add_child(icono)
		area.queue_free()
