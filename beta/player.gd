extends "res://player.gd"

signal fired

@export var arrow_scene: PackedScene = preload("res://beta/arrow.tscn")
@export var shot_cooldown: float = 0.34
var cooldown_left: float = 0.0
var sword_selected := false
var controls_locked: bool = false

func _ready() -> void:
	# Reutiliza movimiento, salud e invulnerabilidad del jugador original,
	# pero deja que el nivel beta gestione su HUD y el reintento por sala.
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	collision_mask = 3
	health = max_health
	_sprite_origin = $Sprite2D.position
	add_to_group("player")
	last_direction = Vector2.UP
	has_sword = false
	_blade.texture = preload("res://beta/espada.svg")
	_blade.modulate = Color.WHITE
	# El filo detecta cuerpos al atacar, pero no es un obstaculo para las flechas.
	_hitbox.collision_layer = 0
	z_index = 5

func _physics_process(delta: float) -> void:
	cooldown_left = maxf(0.0, cooldown_left - delta)
	if controls_locked:
		velocity = Vector2.ZERO
		return
	super._physics_process(delta)
	queue_redraw()

func _unhandled_input(event: InputEvent) -> void:
	if controls_locked:
		return
	if event.is_action_pressed("attack") and not event.is_echo():
		if sword_selected:
			if cooldown_left <= 0.0 and not is_attacking:
				atacar()
				cooldown_left = shot_cooldown
		else:
			shoot()
		get_viewport().set_input_as_handled()

func shoot() -> bool:
	if is_dead or is_complete or controls_locked or cooldown_left > 0.0:
		return false
	cooldown_left = shot_cooldown
	var arrow = arrow_scene.instantiate()
	arrow.direction = last_direction.normalized()
	arrow.shooter = self
	get_parent().add_child(arrow)
	# El proyectil nace dentro del cuerpo y excluye al dueno. No aparece
	# al otro lado de un muro cuando se dispara pegado a el.
	arrow.global_position = global_position
	arrow.rotation = last_direction.angle()
	if is_instance_valid(_visual_tween):
		_visual_tween.kill()
	_visual_tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	_visual_tween.tween_property($Sprite2D, "position", _sprite_origin + last_direction * attack_visual_distance, 0.05)
	_visual_tween.tween_property($Sprite2D, "position", _sprite_origin, 0.10)
	fired.emit()
	return true

func _draw() -> void:
	if is_dead or sword_selected:
		return
	var direction := last_direction.normalized()
	var side := direction.orthogonal()
	var center := direction * 24.0
	draw_polyline(PackedVector2Array([center + side * 15.0, center + direction * 6.0, center - side * 15.0]), Color("deb78e"), 3.0, true)
	draw_line(center + side * 15.0, center - side * 15.0, Color("d0d7df"), 1.0)

# Los limos absorben el filo: tres barridos equivalen a una flecha.
func _try_hit(body: Node2D) -> void:
	if not is_instance_valid(body):
		return
	if not body.is_in_group("beta_slimes"):
		super._try_hit(body)
		return
	if is_attacking and not is_dead and not _hit_this_swing.has(body.get_instance_id()):
		_hit_this_swing[body.get_instance_id()] = true
		body.receive_blade_hit()
