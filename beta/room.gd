extends Node2D

const PROP = preload("res://beta/prop.gd")
const SLIME = preload("res://beta/slime.gd")
const DATA = preload("res://beta/rooms.gd")

var level: Node2D
var data: Dictionary
var bounds: Rect2
var props: Array = []
var enemies: Array = []
var gates: Array = []
var enemy_count: int = 0
var lever_progress: int = 0
var restoring: bool = false
var _font: Font = ThemeDB.fallback_font

func _ready() -> void:
	bounds = Rect2(-data.size / 2.0, data.size)
	_build_walls()
	for hole in data.holes:
		var edge := _solid(hole)
		# Los huecos bloquean cuerpos/cajas, no flechas ni linea de vision.
		edge.collision_layer = 2
	var solved: bool = level.is_completed(data.id)
	for definition in data.props:
		var item = PROP.new()
		item.kind = definition.kind
		item.position = definition.position
		item.active = definition.active or solved
		add_child(item)
		props.append(item)
		item.changed.connect(_on_prop_changed.bind(item))
	var box = find_prop("box")
	var plate = find_prop("plate")
	if box != null and plate != null:
		plate.target_box = box
		if solved:
			box.position = plate.position
	if not solved:
		for location in data.enemies:
			var slime = SLIME.new()
			slime.position = location
			slime.miniboss = data.id == "miniboss"
			slime.max_health = 9 if slime.miniboss else 2
			slime.chase_speed = 72.0 if slime.miniboss else 57.0
			slime.detection_radius = 650.0
			slime.phase = 0.45 + enemies.size() * 0.2
			add_child(slime)
			enemies.append(slime)
			enemy_count += 1
			slime.defeated.connect(_on_enemy_defeated)
	refresh_gates()
	queue_redraw()

func _solid(rect: Rect2) -> StaticBody2D:
	var body := StaticBody2D.new()
	body.position = rect.get_center()
	var collision := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = rect.size
	collision.shape = shape
	body.add_child(collision)
	add_child(body)
	return body

func _build_walls() -> void:
	# Cada lado se divide alrededor de sus puertas. No hay teletransporte
	# sobre paredes: la abertura fisica y el umbral dibujado coinciden.
	for side in ["left", "right", "top", "bottom"]:
		var vertical: bool = side in ["left", "right"]
		var start: float = bounds.position.y if vertical else bounds.position.x
		var end: float = bounds.end.y if vertical else bounds.end.x
		var coordinate: float = bounds.position.x if side == "left" else bounds.end.x
		if not vertical:
			coordinate = bounds.position.y if side == "top" else bounds.end.y
		var openings: Array[float] = []
		for door in data.doors:
			var point: Vector2 = door.position
			if (vertical and is_equal_approx(point.x, coordinate)) or (not vertical and is_equal_approx(point.y, coordinate)):
				openings.append(point.y if vertical else point.x)
		openings.sort()
		var cursor := start
		for opening in openings:
			_wall_segment(vertical, coordinate, cursor, opening - 40.0)
			cursor = opening + 40.0
		_wall_segment(vertical, coordinate, cursor, end)
	for door in data.doors:
		var vertical: bool = absf(door.position.x) > 1.0
		var size := Vector2(24, 80) if vertical else Vector2(80, 24)
		var gate := _solid(Rect2(door.position - size / 2.0, size))
		gates.append(gate)
		# E atraviesa el umbral. Este respaldo impide caminar al vacio
		# si se pasa por una abertura sin pulsar el boton de interaccion.
		var outward: Vector2 = Vector2(signf(door.position.x), 0) if vertical else Vector2(0, signf(door.position.y))
		var backing_size := Vector2(16, 80) if vertical else Vector2(80, 16)
		_solid(Rect2(door.position + outward * 32.0 - backing_size / 2.0, backing_size))

func _wall_segment(vertical: bool, coordinate: float, start: float, end: float) -> void:
	if end <= start:
		return
	_solid(Rect2(Vector2(coordinate - 16.0, start), Vector2(32, end - start)) if vertical else Rect2(Vector2(start, coordinate - 16.0), Vector2(end - start, 32)))

func refresh_gates() -> void:
	for i in gates.size():
		var blocked: bool = not level.requirement_met(data.doors[i].requirement)
		gates[i].get_child(0).set_deferred("disabled", not blocked)
	queue_redraw()

func find_prop(kind: String):
	for item in props:
		if item.kind == kind:
			return item
	return null

func nearby(player: Node2D) -> Dictionary:
	var result := {}
	var nearest := 72.0
	for item in props:
		if item.prompt().is_empty():
			continue
		var distance: float = player.position.distance_to(item.position)
		if distance < nearest:
			nearest = distance
			result = {"prop": item, "text": item.prompt()}
	for door in data.doors:
		var distance: float = player.position.distance_to(door.position)
		# Prioridad al umbral: incluso una caja mal situada junto a la
		# salida no debe impedir retirarse para reiniciar el puzzle.
		if distance <= 96.0:
			var open: bool = level.requirement_met(door.requirement)
			result = {"door": door, "text": "E  " + door.label if open else "Cerrada · " + level.requirement_hint(door.requirement)}
	return result

func interact(player: Node2D) -> void:
	var item := nearby(player)
	if item.has("prop"):
		if item.prop.kind == "sword" and not player.has_sword:
			level.receive_sword()
		elif item.prop.kind == "inscription":
			level.show_message("Grabado: primero el extremo izquierdo, despues el derecho y por ultimo el centro. Ayuda opcional, sin marca.")
		elif not level.is_completed(data.id) or data.id == "hall":
			if not item.prop.interact(player):
				level.show_message("La caja no puede avanzar. Cambia de lado o sal y reentra para reiniciar la sala.")
	elif item.has("door"):
		var door: Dictionary = item.door
		if level.requirement_met(door.requirement):
			level.request_room(door.target, door.spawn)
		else:
			level.show_message(level.requirement_hint(door.requirement))

func _on_prop_changed(item: Node2D) -> void:
	if restoring or level.is_completed(data.id):
		return
	if data.id == "lights2" and item.kind == "torch":
		if props.find(item) != lever_progress:
			for torch in props:
				torch.active = false
				torch.refresh()
			lever_progress = 0
			level.show_message("Las brasas se apagan. Sigue el grabado: este, oeste, sur.")
		else:
			lever_progress += 1
	if data.id == "lever" and item.kind == "lever":
		var expected := [0, 2, 1]
		if props.find(item) != expected[lever_progress]:
			restoring = true
			for lever in props:
				lever.active = false
				lever.refresh()
			lever_progress = 0
			restoring = false
			level.show_message("Las palancas vuelven al inicio. Mira el grabado: 1 → 3 → 2.")
		else:
			lever_progress += 1
	check_completion()

func _on_enemy_defeated() -> void:
	enemy_count = maxi(0, enemy_count - 1)
	check_completion()

func check_completion() -> void:
	if level.is_completed(data.id):
		return
	var solved := false
	match data.id:
		"arrival": solved = _all_props_active()
		"boxes": solved = find_prop("plate").active
		"lever", "lights2": solved = lever_progress == 3
		"torches": solved = _all_props_active()
		"slimes", "miniboss": solved = enemy_count == 0
		"mixed": solved = enemy_count == 0 and find_prop("lever").active
	if solved:
		level.complete_room(data.id)

func _all_props_active() -> bool:
	for item in props:
		if item.kind != "box" and not item.active:
			return false
	return true

func _draw() -> void:
	if data.is_empty():
		return
	draw_rect(bounds.grow(48), Color("0c0a16"))
	draw_rect(bounds, Color("251d30"))
	var columns := int(data.size.x / 48.0)
	var rows := int(data.size.y / 48.0)
	for y in rows:
		for x in columns:
			var tile := Rect2(bounds.position + Vector2(x, y) * 48.0, Vector2(48, 48))
			var shade := Color("382943") if (x + y) % 3 == 0 else Color("32263d")
			draw_rect(tile.grow(-1), shade)
			draw_line(tile.position + Vector2(2, 2), tile.position + Vector2(45, 2), Color("46344f"), 1.0)
	for hole in data.holes:
		draw_rect(hole.grow(5), Color("695078"))
		draw_rect(hole, Color("100d1a"))
		draw_line(hole.position, hole.position + Vector2(hole.size.x, 0), Color("211a2b"), 10.0)
	# Muros con caras superiores, juntas y borde de piedra.
	for body in get_children():
		if body is StaticBody2D and body not in props and body not in gates:
			var shape = body.get_child(0).shape
			var rect := Rect2(body.position - shape.size / 2.0, shape.size)
			# Los huecos ya tienen representacion propia.
			if rect.size.x >= 48 and rect.size.y >= 48:
				continue
			draw_rect(rect, Color("483252"))
			draw_rect(rect, Color("795486"), false, 3.0)
			if rect.size.x > rect.size.y:
				for x in range(int(rect.position.x), int(rect.end.x), 48):
					draw_line(Vector2(x, rect.position.y), Vector2(x, rect.end.y), Color("2c2039"), 2.0)
			else:
				for y in range(int(rect.position.y), int(rect.end.y), 48):
					draw_line(Vector2(rect.position.x, y), Vector2(rect.end.x, y), Color("2c2039"), 2.0)
	for door in data.doors:
		var vertical: bool = absf(door.position.x) > 1.0
		var rect := Rect2(door.position - (Vector2(16, 40) if vertical else Vector2(40, 16)), Vector2(32, 80) if vertical else Vector2(80, 32))
		var open: bool = level.requirement_met(door.requirement)
		draw_rect(rect, Color("345f66") if open else Color("46334d"))
		draw_rect(rect.grow(3), Color("82c9c9") if open else Color("a284b0"), false, 3.0)
		var label_position: Vector2 = door.position
		if vertical:
			label_position += Vector2(28 if door.position.x < 0 else -220, -48)
		else:
			label_position += Vector2(-100, 96 if data.id == "hall" and door.position.y < 0 else 64 if door.position.y < 0 else -42)
		draw_string(_font, label_position, door.label, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("d1bbde"))
	if data.id == "hall":
		for i in DATA.MARK_ROOMS.size():
			var lit: bool = level.is_completed(DATA.MARK_ROOMS[i])
			draw_rect(Rect2(-72 + i * 30, -492, 24, 24), Color("98fff0") if lit else Color("272030"))
			draw_rect(Rect2(-72 + i * 30, -492, 24, 24), Color("a891bb"), false, 2.0)
	if data.id == "lever":
		draw_string(_font, Vector2(-116, -216), "1     →     3     →     2", HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("c7b6da"))
	if data.id == "arrival":
		for item in props:
			var labels := {"dummy": "DISPARA", "torch": "ENCIENDE", "lever": "ACCIONA", "plate": "PESO", "box": "EMPUJA"}
			draw_string(_font, item.position + Vector2(-38, 48), labels[item.kind], HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("b7a8c9"))
	if data.id == "hall2":
		for point in [Vector2(-344, -120), Vector2(344, 120), Vector2(344, -120)]:
			draw_rect(Rect2(point - Vector2(10, 32), Vector2(20, 64)), Color("635077"))
			draw_line(point - Vector2(5, 24), point + Vector2(5, 24), Color("a889c0"), 2.0)
		draw_string(_font, Vector2(-230, -45), "TRES BRASAS  ←", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("c3afdb"))
		draw_string(_font, Vector2(-198, 5), "El corredor de la izquierda esta abierto.", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("8fe4da"))
