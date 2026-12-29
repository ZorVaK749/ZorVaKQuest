extends "res://enemy_budy.gd"

var phase: float = 0.0
var hopping: bool = false
var hop_direction: Vector2 = Vector2.ZERO
var miniboss: bool = false
var _hurtbox: Area2D

func _ready() -> void:
	super._ready()
	collision_mask = 3
	add_to_group("beta_slimes")
	var collision := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 26.0 if miniboss else 16.0
	collision.shape = circle
	add_child(collision)
	# La colision de movimiento permanece en el suelo. La zona de dano
	# sigue la misma pose que el dibujo, sin crear invulnerabilidad al saltar.
	_hurtbox = Area2D.new()
	_hurtbox.name = "ArrowHurtbox"
	_hurtbox.collision_layer = 4
	_hurtbox.collision_mask = 0
	_hurtbox.monitoring = false
	_hurtbox.add_to_group("beta_slime_hurtboxes")
	var radius := 29.0 if miniboss else 18.0
	var round_shape := CollisionShape2D.new()
	var round_top := CircleShape2D.new()
	round_top.radius = radius
	round_shape.shape = round_top
	round_shape.position = Vector2(0, -3)
	_hurtbox.add_child(round_shape)
	var base_shape := CollisionShape2D.new()
	var base := RectangleShape2D.new()
	base.size = Vector2(radius * 2.0, radius)
	base_shape.shape = base
	base_shape.position = Vector2(0, radius / 2.0 - 3.0)
	_hurtbox.add_child(base_shape)
	add_child(_hurtbox)
	_sync_hurtbox()
	z_index = 4

func _physics_process(delta: float) -> void:
	if _dead:
		return
	if not is_instance_valid(_target):
		_target = get_tree().get_first_node_in_group("player") as Node2D
	velocity = Vector2.ZERO
	if not is_instance_valid(_target) or _target.is_dead or _target.is_complete or _target.controls_locked:
		_sync_hurtbox()
		queue_redraw()
		return
	phase += delta
	if phase >= 1.35:
		phase = 0.0
		hop_direction = global_position.direction_to(_target.global_position)
	hopping = phase < 0.36 and global_position.distance_to(_target.global_position) < detection_radius and _has_line_of_sight()
	if hopping:
		velocity = hop_direction * chase_speed * 2.4
	move_and_slide()
	_sync_hurtbox()
	var contact_radius := 43.0 if miniboss else 32.0
	if global_position.distance_to(_target.global_position) < contact_radius:
		_target.take_damage(contact_damage)
	queue_redraw()

func _body_pose() -> Transform2D:
	var lift := sin(phase / 0.36 * PI) * 12.0 if hopping else 0.0
	var squash := 0.82 if phase > 1.08 else 1.0
	return Transform2D(Vector2(1.0 / squash, 0), Vector2(0, squash), Vector2(0, -lift))

func _sync_hurtbox() -> void:
	_hurtbox.transform = _body_pose()
	_hurtbox.force_update_transform()

func _draw() -> void:
	var radius := 29.0 if miniboss else 18.0
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.42))
	draw_circle(Vector2(0, 24), radius, Color(0.03, 0.02, 0.07, 0.6))
	draw_set_transform_matrix(_body_pose())
	draw_circle(Vector2(0, -3), radius, Color("8bce9b"))
	draw_rect(Rect2(-radius, -3, radius * 2, radius), Color("8bce9b"))
	draw_circle(Vector2(-radius * 0.3, -radius * 0.5), radius * 0.26, Color("caf1bf"))
	draw_line(Vector2(-7, -3), Vector2(-7, 2), Color("243748"), 3.0)
	draw_line(Vector2(7, -3), Vector2(7, 2), Color("243748"), 3.0)
	draw_set_transform(Vector2.ZERO)
	if miniboss:
		draw_rect(Rect2(-34, -53, 68, 5), Color("2b1935"))
		draw_rect(Rect2(-34, -53, 68.0 * health / max_health, 5), Color("a9dfb3"))

var blade_hits := 0

func receive_blade_hit() -> void:
	blade_hits += 1
	if blade_hits >= 3:
		blade_hits = 0
		take_damage(1)
