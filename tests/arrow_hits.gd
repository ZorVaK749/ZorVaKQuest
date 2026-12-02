extends SceneTree

# Regresion aislada: objetivo dentro del origen del raycast y silueta en salto.
const SLIME = preload("res://beta/slime.gd")
const ARROW = preload("res://beta/arrow.tscn")
var failures: int = 0
var checks: int = 0
var world: Node2D

func _initialize() -> void:
	call_deferred("run")

func check(condition: bool, label: String) -> void:
	checks += 1
	if condition:
		print("PASS: ", label)
	else:
		failures += 1
		push_error(label)

func target(boss: bool, position: Vector2, jump_phase: float = -1.0):
	var slime = SLIME.new()
	slime.miniboss = boss
	slime.max_health = 20
	slime.position = position
	world.add_child(slime)
	slime.set_physics_process(false)
	slime.phase = maxf(0.0, jump_phase)
	slime.hopping = jump_phase >= 0.0
	slime._sync_hurtbox()
	return slime

func shoot(position: Vector2, direction: Vector2 = Vector2.RIGHT):
	var arrow = ARROW.instantiate()
	arrow.position = position
	arrow.direction = direction
	arrow.rotation = direction.angle()
	world.add_child(arrow)
	return arrow

func clear_targets() -> void:
	for child in world.get_children():
		world.remove_child(child)
		child.queue_free()
	await physics_frame
	await physics_frame

func run() -> void:
	for argument in OS.get_cmdline_user_args():
		if argument.begins_with("--ticks="):
			var ticks := argument.trim_prefix("--ticks=").to_int()
			if ticks > 0:
				Engine.physics_ticks_per_second = ticks
	world = Node2D.new()
	root.add_child(world)
	for boss in [false, true]:
		var label := "minijefe" if boss else "limo"
		var slime = target(boss, Vector2(100, 0))
		await physics_frame
		await physics_frame
		var arrow = shoot(Vector2(100, 0))
		await create_timer(0.16).timeout
		check(slime.health == 19, "Origen dentro del %s: impacto unico, sin atravesarlo" % label)
		check(not is_instance_valid(arrow), "La flecha se consume dentro del %s" % label)
		await clear_targets()
		# En mitad del salto el dibujo sube 12 px. Esta trayectoria cruza
		# su parte superior visible, pero no el antiguo circulo de los pies.
		slime = target(boss, Vector2(140, 0), 0.18)
		await physics_frame
		await physics_frame
		arrow = shoot(Vector2(0, -37 if boss else -27))
		await create_timer(0.4).timeout
		check(slime.health == 19, "El arco alcanza la silueta elevada del %s en salto" % label)
		check(not is_instance_valid(arrow), "El impacto visible en %s consume la flecha" % label)
		await clear_targets()
		# No agrandar la colision a ciegas: los pies quedan fuera del
		# dibujo elevado, aunque sigan existiendo para moverse por el suelo.
		slime = target(boss, Vector2(140, 0), 0.18)
		await physics_frame
		await physics_frame
		arrow = shoot(Vector2(0, 22 if boss else 14))
		await create_timer(0.4).timeout
		check(slime.health == 20 and is_instance_valid(arrow), "No hay impacto fantasma bajo la silueta elevada del %s" % label)
		await clear_targets()
		slime = target(boss, Vector2(140, 0), 1.2)
		await physics_frame
		await physics_frame
		arrow = shoot(Vector2(0, -30 if boss else -20))
		await create_timer(0.4).timeout
		check(slime.health == 20 and is_instance_valid(arrow), "La contraccion del %s no deja una zona de impacto por encima del dibujo" % label)
		await clear_targets()
		# Una pared sigue teniendo prioridad sobre la zona vulnerable.
		slime = target(boss, Vector2(140, 0), 0.18)
		var wall := StaticBody2D.new()
		wall.position = Vector2(60, 0)
		var collision := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(12, 120)
		collision.shape = rectangle
		wall.add_child(collision)
		world.add_child(wall)
		await physics_frame
		await physics_frame
		arrow = shoot(Vector2(0, -20))
		await create_timer(0.3).timeout
		check(slime.health == 20 and not is_instance_valid(arrow), "La flecha no dana al %s a traves de una pared" % label)
		await clear_targets()
		# Varias fases, incluida la contraccion, y trayectorias cardinales
		# y diagonales sobre el centro visible. Pose fija para reproducibilidad.
		for jump_phase in [0.09, 0.18, 0.27, 1.2]:
			for direction in [Vector2.RIGHT, Vector2.UP, Vector2(1, 1).normalized(), Vector2(-1, 1).normalized()]:
				slime = target(boss, Vector2(140, 0), jump_phase)
				await physics_frame
				await physics_frame
				var center: Vector2 = slime.position + slime._body_pose() * Vector2(0, -3)
				arrow = shoot(center - direction * 100.0, direction)
				await create_timer(0.3).timeout
				check(slime.health == 19 and not is_instance_valid(arrow), "Silueta %s: fase %.2f, direccion %s, un impacto" % [label, jump_phase, direction])
				await clear_targets()
		# Salto real: no congelar el objetivo como hacia la prueba antigua
		# del minijefe. El jugador sirve tambien de objetivo de persecucion.
		var player = load("res://beta/player.tscn").instantiate()
		player.position = Vector2(-240, 0)
		world.add_child(player)
		player.set_physics_process(false)
		slime = target(boss, Vector2(140, 0), 1.34)
		slime.detection_radius = 650.0 # Igual que la configuracion de salas beta.
		slime.set_physics_process(true)
		await physics_frame
		await physics_frame
		arrow = shoot(Vector2(0, -14))
		arrow.shooter = player
		await create_timer(0.35).timeout
		check(slime.position.x < 140 and slime.health == 19 and not is_instance_valid(arrow), "Impacto real contra %s saltando y avanzando" % label)
		await clear_targets()
	print("Arrow hit checks: ", checks, " | Failures: ", failures)
	quit(0 if failures == 0 else 1)
