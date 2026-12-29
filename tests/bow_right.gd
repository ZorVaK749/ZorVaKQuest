extends SceneTree

var failed := 0

func _initialize() -> void:
	call_deferred("run")

func key(code: Key, pressed: bool) -> void:
	var event := InputEventKey.new()
	event.physical_keycode = code
	event.keycode = code
	event.pressed = pressed
	Input.parse_input_event(event)
	Input.flush_buffered_events()

func check(ok: bool, label: String) -> void:
	print("PASS " if ok else "FAIL ", label)
	if not ok:
		failed += 1

func run() -> void:
	var level = load("res://beta/nivel_1.tscn").instantiate()
	root.add_child(level)
	var dummy = level.room.find_prop("dummy")
	for code in [KEY_D, KEY_RIGHT]:
		# Una linea libre y el dummy a la derecha. Usar eventos reales de input.
		level.player.position = dummy.position - Vector2(160,0)
		dummy.active = false
		await create_timer(0.4).timeout
		key(code, true)
		for i in 4:
			await physics_frame
		key(code, false)
		key(KEY_SPACE, true)
		key(KEY_SPACE, false)
		var shots := get_nodes_in_group("beta_projectiles")
		check(shots.size() == 1 and shots[0].direction.is_equal_approx(Vector2.RIGHT), "Flecha orientada al este: " + OS.get_keycode_string(code))
		if shots.size() == 1:
			for i in 11:
				await physics_frame
			check(is_instance_valid(shots[0]) and shots[0].travelled > 45, "Sale del cuerpo del Ranger")
		await create_timer(0.45).timeout
		check(dummy.active, "Impacta en el dummy a la derecha")
	# La propia espada sigue detectando cuerpos aunque no sea un blanco.
	var target = level.room.find_prop("dummy")
	target.active = false
	level.player.position = target.position - Vector2(38,0)
	level.player.has_sword = true
	level.player.sword_selected = true
	await physics_frame
	key(KEY_SPACE, true)
	key(KEY_SPACE, false)
	await create_timer(0.25).timeout
	check(target.active, "El filo conserva su deteccion de cuerpos")
	quit(1 if failed else 0)
