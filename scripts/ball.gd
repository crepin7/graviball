extends CharacterBody2D

# GRAVIBALL — Ball controller
# Inverse la gravité en appuyant sur ESPACE (ou tap sur mobile)

const SPEED: float = 320.0
const JUMP_BOOST: float = 200.0
const MAX_FALL: float = 1200.0

signal died
signal reached_exit

var gravity_direction: int = 1  # +1 = vers le bas, -1 = vers le haut
var can_flip: bool = true
var start_position: Vector2 = Vector2(360, 200)
var flip_cooldown_remaining: float = 0.0

func _ready() -> void:
	start_position = position
	flip_cooldown_remaining = 0.0

func _physics_process(delta: float) -> void:
	# Décrément cooldown
	if flip_cooldown_remaining > 0.0:
		flip_cooldown_remaining -= delta
		if flip_cooldown_remaining < 0.0:
			flip_cooldown_remaining = 0.0

	# Vérifie si flip est autorisé
	can_flip = flip_cooldown_remaining <= 0.0

	# Gravité — on applique manuellement car la gravité par défaut est fixée
	var gravity: float = 980.0 * gravity_direction
	if not is_on_floor() and not is_on_ceiling():
		velocity.y += gravity * delta
	else:
		velocity.y = 0.0

	# Input horizontal
	var input_x: float = 0.0
	input_x += Input.get_action_strength("move_right")
	input_x -= Input.get_action_strength("move_left")
	velocity.x = input_x * SPEED

	# Input vertical additionnel
	var input_y: float = 0.0
	input_y += Input.get_action_strength("move_down")
	input_y -= Input.get_action_strength("move_up")
	if input_y != 0.0:
		velocity.y += input_y * JUMP_BOOST * delta * 10.0

	# Clamp
	if velocity.y > MAX_FALL:
		velocity.y = MAX_FALL
	elif velocity.y < -MAX_FALL:
		velocity.y = -MAX_FALL

	move_and_slide()

	# Flip via espace
	if Input.is_action_just_pressed("flip_gravity") and can_flip:
		flip_gravity()

	# Reset si hors zone
	if position.y > 1400 or position.y < -100:
		die()

func flip_gravity() -> void:
	if not can_flip:
		return
	gravity_direction = -gravity_direction
	velocity.y = 0.0
	flip_cooldown_remaining = 0.2

func die() -> void:
	died.emit()
	# Petit délai visuel puis reset
	await get_tree().create_timer(0.3).timeout
	if is_inside_tree():
		position = start_position
		velocity = Vector2.ZERO
		gravity_direction = 1
		flip_cooldown_remaining = 0.0

func win() -> void:
	reached_exit.emit()