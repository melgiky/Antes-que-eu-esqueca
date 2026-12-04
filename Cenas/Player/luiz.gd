
extends CharacterBody2D

@export var speed := 80.0
@export var acceleration := 900.0
@export var friction := 1100.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var can_move := true

var last_direction := Vector2.DOWN
var sprite_base_position := Vector2.ZERO
var bob_time := 0.0


func _ready() -> void:
	sprite_base_position = animated_sprite.position
	animated_sprite.play("idle_down")


func _physics_process(delta: float) -> void:

	if not can_move:
		velocity = velocity.move_toward(
			Vector2.ZERO,
			friction * delta
		)

		move_and_slide()
		update_animation(delta)
		return

	var input_direction := Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	# Movimento com aceleração
	if input_direction != Vector2.ZERO:
		velocity = velocity.move_toward(
			input_direction * speed,
			acceleration * delta
		)

		last_direction = input_direction

	else:
		# Desaceleração
		velocity = velocity.move_toward(
			Vector2.ZERO,
			friction * delta
		)

	move_and_slide()

	update_animation(delta)


func update_animation(delta: float) -> void:

	# -------------------------
	# PARADO
	# -------------------------

	if velocity.length() < 5.0:

		bob_time = 0.0

		animated_sprite.position = animated_sprite.position.lerp(
			sprite_base_position,
			12.0 * delta
		)

		if last_direction.y > 0.3:
			play_animation("idle_down")

		elif last_direction.y < -0.3:
			play_animation("idle_up")

		else:
			play_animation("idle_side")

		return


	# -------------------------
	# ANDANDO
	# -------------------------

	if abs(velocity.x) > abs(velocity.y):

		play_animation("walk_side")

		animated_sprite.flip_h = velocity.x < 0

	else:

		if velocity.y > 0:
			play_animation("walk_down")
		else:
			play_animation("walk_up")


	# -------------------------
	# BOBBING
	# -------------------------

	bob_time += delta * 10.0

	var bob := sin(bob_time) * 0.3

	animated_sprite.position = sprite_base_position + Vector2(
		0,
		bob
	)


# Evita reiniciar a animação desnecessariamente
func play_animation(anim_name: String) -> void:

	if animated_sprite.animation != anim_name:
		animated_sprite.play(anim_name)
