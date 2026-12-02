extends SceneTree

var failures: int = 0
var checks: int = 0
var level

func _initialize() -> void:
	call_deferred("run")

func check(condition: bool, label: String) -> void:
	checks += 1
	if condition:
		print("PASS: ", label)
	else:
		failures += 1
		push_error(label)

func visit(id: String, spawn: Vector2 = Vector2(0, 216)) -> void:
	level.request_room(id, spawn)
	await process_frame
	await physics_frame
	await physics_frame
	for enemy in level.room.enemies:
		if is_instance_valid(enemy):
			enemy.set_physics_process(false)

func press_interact(position: Vector2) -> void:
	level.player.position = position
	var event := InputEventAction.new()
	event.action = "beta_interact"
	event.pressed = true
	level._unhandled_input(event)

func push_box(box, direction: Vector2, steps: int) -> bool:
	for i in steps:
		level.player.position = box.position - direction * 49.0
		level.player.last_direction = direction
		await physics_frame
		if not box.push(direction):
			return false
		await create_timer(0.18).timeout
	return true

func run() -> void:
	level = load("res://beta/nivel_1.tscn").instantiate()
	root.add_child(level)
	current_scene = level
	await physics_frame
	await physics_frame
	await create_timer(0.2).timeout
	check(level.room_id == "arrival", "La beta empieza en la llegada")
	check(level.player.health == 3 and not level.player.has_sword, "Tres corazones y sin espada")
	check(level.player.arrow_scene != null, "El arco esta disponible desde el inicio")
	check(level.mark_count() == 0, "No hay progreso heredado de otra partida")
	var crossing := Transform2D(0, Vector2(0, -240))
	check(level.player.test_move(crossing, Vector2(0, -110)), "La primera puerta bloquea antes de completar mecanismos")
	var body_origin: Vector2 = level.player.position
	var collision_origin: Vector2 = level.player.get_node("CollisionShape2D").global_position
	check(level.player.shoot(), "El arco dispara sin espada")
	check(not level.player.shoot(), "El cooldown impide disparos repetidos inmediatos")
	await create_timer(0.045).timeout
	check(level.player.position == body_origin and level.player.get_node("CollisionShape2D").global_position == collision_origin, "Disparar no desplaza cuerpo ni colision")
	check(level.player.get_node("Sprite2D").position != Vector2.ZERO, "El disparo tiene impulso solo visual")
	await create_timer(0.4).timeout
	check(level.player.get_node("Sprite2D").position.is_equal_approx(Vector2.ZERO), "El sprite regresa a su origen")
	# Proyectil real contra dummy, no una llamada directa a take_damage.
	level.player.position = Vector2(-288, 96)
	level.player.last_direction = Vector2.UP
	level.player.shoot()
	await create_timer(0.5).timeout
	check(level.room.find_prop("dummy").active, "Una flecha real activa el dummy")
	check(level.player.health == 3, "Las flechas excluyen al propietario")
	press_interact(Vector2(-96, -48))
	check(level.room.find_prop("torch").active, "B/E enciende una antorcha por proximidad")
	check(get_nodes_in_group("beta_projectiles").is_empty(), "Interactuar no dispara")
	press_interact(Vector2(96, -48))
	check(level.room.find_prop("lever").active, "B/E acciona palanca")
	var box = level.room.find_prop("box")
	check(await push_box(box, Vector2.RIGHT, 6), "Caja del tutorial se mueve fisicamente hasta la placa")
	await physics_frame
	await process_frame
	check(level.is_completed("arrival"), "Dummy y tres mecanismos completan llegada")
	await physics_frame
	check(not level.player.test_move(crossing, Vector2(0, -72)), "La puerta completada permite llegar al umbral")
	check(level.player.test_move(crossing, Vector2(0, -150)), "El respaldo del umbral evita caminar al vacio")
	# Usa la transicion normal por interaccion con el umbral.
	press_interact(Vector2(0, -270))
	await process_frame
	await physics_frame
	await physics_frame
	check(level.room_id == "hall", "La primera puerta lleva al Hall por interaccion")
	check(level.room.data.doors.size() == 8, "El Hall tiene exactamente ocho puertas")
	check(level.ROOMS.MARK_ROOMS.size() == 5, "Existen exactamente cinco objetivos de marca")
	check(not level.requirement_met("marks"), "La salida norte exige las cinco marcas")
	# El Hall no genera una marca al derrotar sus limos.
	for enemy in level.room.enemies:
		enemy.take_damage(99)
	await process_frame
	check(level.mark_count() == 0, "Los limos del Hall no cuentan como sala de combate")
	await visit("empty")
	press_interact(Vector2(0, -168))
	check(level.message.contains("Grabado"), "La pista de pared se puede consultar")
	check(level.mark_count() == 0 and not level.is_completed("empty"), "Sala misteriosa no exige completarse ni genera marca")
	# Una caja puede quedar mal colocada y se restaura al reentrar.
	await visit("boxes", Vector2(384, 0))
	box = level.room.find_prop("box")
	var initial: Vector2 = box.position
	check(await push_box(box, Vector2.DOWN, 1), "Caja se desplaza a una posicion parcial")
	check(not level.is_completed("boxes"), "Mover parcialmente no completa el puzzle")
	box.position = Vector2(432, 0)
	press_interact(Vector2(384, 0))
	await process_frame
	await physics_frame
	check(level.room_id == "hall", "Una caja junto a la salida no impide salir y reiniciar")
	await visit("boxes", Vector2(384, 0))
	box = level.room.find_prop("box")
	check(box.position == initial, "Sala incompleta se reinicia al reentrar")
	check(await push_box(box, Vector2.DOWN, 1), "Recorrido de caja: rodear hueco por abajo")
	check(await push_box(box, Vector2.RIGHT, 8), "Recorrido de caja: cruzar el borde inferior")
	check(await push_box(box, Vector2.UP, 7), "Recorrido de caja: llegar a la placa por la derecha")
	await process_frame
	check(level.is_completed("boxes") and level.mark_count() == 1, "La placa completa la sala y enciende solo una marca")
	await visit("hall")
	await visit("boxes")
	check(level.room.find_prop("box").position == level.room.find_prop("plate").position, "Caja completada permanece sobre la placa al volver")
	# Palancas: secuencia legible en la propia sala, sin visitar pista opcional.
	await visit("lever")
	press_interact(Vector2(0, -48))
	check(level.room.lever_progress == 0 and not level.room.props[1].active, "Orden incorrecto reinicia palancas con respuesta")
	press_interact(Vector2(-192, -48))
	check(level.room.lever_progress == 1, "Orden correcto conserva avance parcial")
	level.player.take_damage(99)
	check(level.player.is_dead, "El jugador puede morir durante un puzzle incompleto")
	check(not level.player.shoot(), "No dispara despues de morir")
	level.retry_room()
	await process_frame
	await physics_frame
	await physics_frame
	check(level.room.lever_progress == 0 and level.player.health == 3, "Reintento reinicia sala incompleta y restaura salud")
	check(level.is_completed("boxes") and level.mark_count() == 1, "Morir conserva las marcas completadas")
	for position in [Vector2(-192, -48), Vector2(192, -48), Vector2(0, -48)]:
		press_interact(position)
	check(level.is_completed("lever"), "La secuencia 1-3-2 completa palancas")
	await visit("torches")
	for item in level.room.props:
		press_interact(item.position + Vector2(0, 48))
	check(level.is_completed("torches"), "Encender las tres antorchas completa su sala")
	await visit("slimes")
	var moving_slime = level.room.enemies[0]
	level.player.position = Vector2(-240, -144)
	var slime_origin: Vector2 = moving_slime.position
	moving_slime.phase = 1.30
	moving_slime.set_physics_process(true)
	await create_timer(0.3).timeout
	check(moving_slime.position.x < slime_origin.x, "El limo salta hacia el jugador con movimiento real")
	level.player._invulnerability_left = 0.0
	var previous_health: int = level.player.health
	moving_slime.position = level.player.position + Vector2(25, 0)
	await physics_frame
	await physics_frame
	check(level.player.health == previous_health - 1, "El contacto real del limo causa dano")
	level.player.take_damage(1)
	check(level.player.health == previous_health - 1, "Invulnerabilidad evita dano repetido inmediato en beta")
	moving_slime.set_physics_process(false)
	level.room.enemies[0].take_damage(99)
	check(not level.is_completed("slimes"), "Un solo limo no completa la sala de combate")
	for enemy in level.room.enemies:
		if is_instance_valid(enemy):
			enemy.take_damage(99)
	check(level.is_completed("slimes"), "Todos los limos de su sala generan marca")
	await visit("mixed")
	press_interact(Vector2(-288, -144))
	check(not level.is_completed("mixed"), "La palanca sola no completa la sala mixta")
	for enemy in level.room.enemies:
		enemy.take_damage(99)
	check(level.is_completed("mixed") and level.mark_count() == 5, "Combate y palanca completan la quinta marca")
	await visit("hall")
	check(level.requirement_met("marks"), "Cinco marcas abren la salida del Hall")
	var hall_crossing := Transform2D(0, Vector2(0, -432))
	check(not level.player.test_move(hall_crossing, Vector2(0, -96)), "La salida abierta permite llegar al umbral sin colision residual")
	# Alcance y colision con paredes usando proyectiles reales.
	await visit("arrival", Vector2(384, 96))
	var dummy = level.room.find_prop("dummy")
	dummy.active = false
	dummy.position = Vector2(0, -144)
	level.player.position = Vector2(0, 144)
	level.player.last_direction = Vector2.UP
	level.player.cooldown_left = 0.0
	level.player.shoot()
	await create_timer(0.6).timeout
	check(dummy.active, "Las flechas cruzan huecos de suelo sin chocar con ellos")
	level.player.position = Vector2(384, 96)
	level.player.last_direction = Vector2.RIGHT
	level.player.cooldown_left = 0.0
	level.player.shoot()
	await create_timer(0.3).timeout
	check(get_nodes_in_group("beta_projectiles").is_empty(), "Una pared detiene y elimina flechas")
	var arrow = load("res://beta/arrow.tscn").instantiate()
	arrow.position = Vector2(-200, 230)
	arrow.direction = Vector2.RIGHT
	arrow.max_range = 40.0
	arrow.shooter = level.player
	level.add_child(arrow)
	await create_timer(0.15).timeout
	check(not is_instance_valid(arrow), "Las flechas se eliminan al agotar alcance")
	var directions := [Vector2.LEFT, Vector2.RIGHT, Vector2.UP, Vector2.DOWN, Vector2(-1, -1), Vector2(1, -1), Vector2(-1, 1), Vector2(1, 1)]
	var normalized := true
	for direction in directions:
		var diagonal = load("res://beta/arrow.tscn").instantiate()
		diagonal.direction = direction
		diagonal.shooter = level.player
		level.add_child(diagonal)
		normalized = normalized and is_equal_approx(diagonal.direction.length(), 1.0) and diagonal.direction.is_equal_approx(direction.normalized())
		diagonal.queue_free()
	check(normalized, "Las ocho direcciones de flecha mantienen velocidad normalizada")
	await visit("miniboss")
	var miniboss = level.room.enemies[0]
	level.player.position = Vector2(0, 144)
	level.player.last_direction = Vector2.UP
	for i in 9:
		level.player.cooldown_left = 0.0
		level.player.shoot()
		await create_timer(0.55).timeout
	check(level.is_completed("miniboss") and not is_instance_valid(miniboss), "Nueve flechas reales derrotan al minijefe")
	press_interact(Vector2(0, -270))
	await process_frame
	await physics_frame
	check(level.room_id == "hall2", "La beta llega al segundo Hall tras el minijefe")
	check(not level.player.has_sword, "No se entrega espada antes de implementar su hallazgo")
	# Una nueva instancia no hereda el progreso de la anterior.
	root.remove_child(level)
	level.queue_free()
	level = load("res://beta/nivel_1.tscn").instantiate()
	root.add_child(level)
	current_scene = level
	await physics_frame
	check(level.mark_count() == 0 and not level.is_completed("arrival"), "Una nueva partida comienza limpia, sin falso guardado en disco")
	print("Beta checks: ", checks, " | Failures: ", failures)
	quit(0 if failures == 0 else 1)
