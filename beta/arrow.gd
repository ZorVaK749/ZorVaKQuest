extends Node2D

@export var speed: float = 560.0
@export var max_range: float = 660.0
@export var damage: int = 1
var direction: Vector2 = Vector2.RIGHT
var shooter: CollisionObject2D
var travelled: float = 0.0
var spent: bool = false

func _ready() -> void:
	add_to_group("beta_projectiles")
	direction = direction.normalized()
	z_index = 8

func _physics_process(delta: float) -> void:
	if spent:
		return
	if is_instance_valid(shooter):
		if shooter.is_dead:
			spent = true
			queue_free()
			return
		if shooter.controls_locked:
			return
	var distance := minf(speed * delta, max_range - travelled)
	var destination := global_position + direction * distance
	var hit := _cast_segment(global_position, destination)
	if not hit.is_empty():
		spent = true
		global_position = hit.position
		var body = hit.collider
		if body.is_in_group("beta_slime_hurtboxes"):
			body = body.get_parent()
		if body.has_method("take_damage"):
			body.take_damage(damage)
		queue_free()
		return
	global_position = destination
	travelled += distance
	if travelled >= max_range:
		spent = true
		queue_free()

func _cast_segment(from: Vector2, to: Vector2) -> Dictionary:
	# Mascaras: 1 muros/cajas/dummy; 4 silueta del limo (capa 3 del editor).
	# La mascara 2 (huecos del suelo) sigue sin detener proyectiles.
	var query := PhysicsRayQueryParameters2D.create(from, to, 1 | 4)
	query.collide_with_areas = true
	query.hit_from_inside = true
	var excluded: Array[RID] = []
	if is_instance_valid(shooter):
		excluded.append(shooter.get_rid())
	query.exclude = excluded
	var space := get_world_2d().direct_space_state
	var hit := space.intersect_ray(query)
	# No usar el circulo de los pies como zona de dano: podria quedar
	# delante de la silueta durante el salto. Repetir conserva el muro
	# o hurtbox mas cercano, sin atravesar obstaculos.
	while not hit.is_empty() and hit.collider.is_in_group("beta_slimes"):
		excluded.append(hit.collider.get_rid())
		query.exclude = excluded
		hit = space.intersect_ray(query)
	return hit

func _draw() -> void:
	draw_line(Vector2(-15, 0), Vector2(8, 0), Color("e8d3b6"), 2.0)
	draw_colored_polygon(PackedVector2Array([Vector2(13, 0), Vector2(4, -4), Vector2(4, 4)]), Color("b8f3ed"))
	draw_line(Vector2(-12, -4), Vector2(-8, 0), Color("9c81bf"), 2.0)
