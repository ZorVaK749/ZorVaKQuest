extends Node2D

const ROOMS = preload("res://beta/rooms.gd")
const ROOM = preload("res://beta/room.gd")
const PLAYER = preload("res://beta/player.tscn")
const HUD = preload("res://beta/hud.gd")

@export var start_room: String = "arrival"
var completed: Dictionary = {}
var visited: Dictionary = {}
var room_id: String = ""
var room: Node2D
var player: CharacterBody2D
var hud: Control
var transitioning: bool = false
var message: String = ""
var message_left: float = 0.0
var spawn_point: Vector2 = Vector2(0, 216)
const SWORD_TEXT := "La ultima brasa se refleja en el filo. ZorVaK levanta la espada; el arco sigue a su espalda."
var reading := false
var letters := 0.0
var show_map: bool = false

func _ready() -> void:
	RenderingServer.set_default_clear_color(Color("0d0b18"))
	player = PLAYER.instantiate()
	add_child(player)
	player.died.connect(_on_player_died)
	var canvas := CanvasLayer.new()
	add_child(canvas)
	hud = Control.new()
	hud.set_script(HUD)
	hud.level = self
	canvas.add_child(hud)
	_enter_room(start_room, spawn_point)
	show_message("Viajas con tu arco. A: Espacio/click · B: E · TAB: plano.", 8.0)

func _process(delta: float) -> void:
	if is_instance_valid(room) and is_instance_valid(player):
		# Las salas pequenas caben completas entre las bandas del HUD.
		# El Hall se desplaza solo en vertical, sin mostrar el vacio exterior.
		var camera: Camera2D = player.get_node("Camera2D")
		var visible_height := (get_viewport_rect().size.y - 188.0) / camera.zoom.y
		var scroll := maxf(0.0, (room.data.size.y - visible_height) / 2.0)
		camera.global_position = Vector2(0, clampf(player.position.y, -scroll, scroll) + 7.0)
	if reading:
		letters = minf(SWORD_TEXT.length(), letters + delta * 38.0)
	message_left = maxf(0.0, message_left - delta)
	if message_left == 0.0:
		message = ""
	if is_instance_valid(hud):
		hud.queue_redraw()

func _unhandled_input(event: InputEvent) -> void:
	if reading:
		if event.is_action_pressed("beta_interact") and not event.is_echo():
			if letters < SWORD_TEXT.length():
				letters = SWORD_TEXT.length()
			else:
				reading = false
				player.controls_locked = false
				show_message("Espacio/click: usar arma. E lejos de objetos: alternar espada y arco.", 8.0)
		get_viewport().set_input_as_handled()
		return
	if event.is_action_pressed("beta_map") and not event.is_echo() and not player.is_dead:
		show_map = not show_map
		player.controls_locked = show_map or transitioning
		get_viewport().set_input_as_handled()
		return
	if player.is_dead:
		if event.is_action_pressed("beta_retry") and not event.is_echo():
			retry_room()
			get_viewport().set_input_as_handled()
		return
	if show_map or transitioning:
		return
	if event.is_action_pressed("beta_interact") and not event.is_echo():
		if player.has_sword and room.nearby(player).is_empty() and not player.is_attacking:
			player.sword_selected = not player.sword_selected
			player.queue_redraw()
		else:
			room.interact(player)
		get_viewport().set_input_as_handled()

func request_room(id: String, spawn: Vector2) -> void:
	if transitioning or not ROOMS.TITLES.has(id):
		return
	transitioning = true
	player.controls_locked = true
	_enter_room.call_deferred(id, spawn)

func _enter_room(id: String, spawn: Vector2) -> void:
	# Solo los objetivos completos viven en este nivel. Cada visita construye
	# una sala limpia y restaura despues sus objetivos ya resueltos.
	for arrow in get_tree().get_nodes_in_group("beta_projectiles"):
		arrow.get_parent().remove_child(arrow)
		arrow.queue_free()
	if is_instance_valid(room):
		remove_child(room)
		room.queue_free()
	room_id = id
	spawn_point = spawn
	visited[id] = true
	room = ROOM.new()
	room.level = self
	room.data = ROOMS.get_room(id)
	add_child(room)
	move_child(room, 0)
	player._reset_visual()
	player.position = spawn
	player.velocity = Vector2.ZERO
	player.cooldown_left = 0.15
	player.controls_locked = false
	player.get_node("Camera2D").reset_smoothing()
	transitioning = false
	show_map = false
	message = ""
	if id == "hall2":
		show_message("Hall II. Busca el resplandor de la puerta suroeste.", 12.0)

func is_completed(id: String) -> bool:
	return completed.get(id, false)

func mark_count() -> int:
	var count := 0
	for id in ROOMS.MARK_ROOMS:
		if is_completed(id):
			count += 1
	return count

func requirement_met(requirement: String) -> bool:
	if requirement.is_empty():
		return true
	if requirement == "marks":
		return mark_count() == 5
	return is_completed(requirement)

func receive_sword() -> void:
	if player.has_sword or room_id != "shrine":
		return
	player.has_sword = true
	player.sword_selected = true
	complete_room("shrine")
	var pedestal = room.find_prop("sword")
	pedestal.active = true
	pedestal.refresh()
	reading = true
	letters = 0.0
	player.controls_locked = true

func requirement_hint(requirement: String) -> String:
	match requirement:
		"lights2": return "Sigue el orden de las brasas."
		"marks": return "Faltan marcas: %d de 5 encendidas." % mark_count()
		"arrival": return "Prueba el arco y completa antorcha, palanca y caja/placa."
		"miniboss": return "El guardian sigue bloqueando el pasillo."
	return "Completa el objetivo de la sala."

func complete_room(id: String) -> void:
	if is_completed(id):
		return
	completed[id] = true
	room.refresh_gates()
	if id in ROOMS.MARK_ROOMS:
		show_message("Sala completada. Una marca se ilumina en la puerta del Hall. Progreso de partida: %d/5." % mark_count(), 5.0)
	elif id == "arrival":
		show_message("Los mecanismos abren la primera puerta. Acercate al umbral y pulsa E.", 6.0)
	elif id == "miniboss":
		show_message("El pasillo esta libre. La puerta norte lleva al segundo Hall.", 6.0)

func show_message(text: String, seconds: float = 5.0) -> void:
	message = text
	message_left = seconds

func _on_player_died() -> void:
	show_map = false
	show_message("Has caido. R: reintentar esta sala. Tus salas completadas se conservan.", 9999.0)

func retry_room() -> void:
	if transitioning or not player.is_dead:
		return
	player.health = player.max_health
	player.is_dead = false
	player.is_complete = false
	player.is_attacking = false
	player._invulnerability_left = 1.0
	player.get_node("Sprite2D").modulate.a = 1.0
	request_room(room_id, spawn_point)
