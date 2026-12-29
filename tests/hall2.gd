extends SceneTree

var level
var failures := 0
var checks := 0

func _initialize() -> void:
	call_deferred("run")

func check(value: bool, description: String) -> void:
	checks += 1
	if not value:
		failures += 1
		push_error(description)

func interact(pos: Vector2) -> void:
	level.player.position = pos
	key("beta_interact")

func key(action: String) -> void:
	var event := InputEventAction.new()
	event.action = action
	event.pressed = true
	level._unhandled_input(event)

func settle() -> void:
	await process_frame
	await physics_frame
	await physics_frame

func run() -> void:
	level = load("res://beta/nivel_1.tscn").instantiate()
	level.start_room = "hall2"
	root.add_child(level)
	await settle()
	interact(Vector2(-320,120))
	await settle()
	check(level.room_id == "lights2", "Entrada por el suroeste")
	interact(Vector2(-440,0))
	await settle()
	check(level.room_id == "lights2", "Pedestal bloqueado")
	interact(Vector2(216,-150))
	interact(Vector2(-160,165))
	check(level.room.lever_progress == 0 and not level.room.props[0].active, "Error apaga las brasas")
	for torch in level.room.props:
		interact(torch.position)
	check(level.is_completed("lights2") and level.mark_count() == 0, "Resolver no suma marcas al primer Hall")
	interact(Vector2(-440,0))
	await settle()
	check(level.room_id == "shrine" and not level.player.has_sword, "Recogida explicita")
	interact(Vector2.ZERO)
	check(level.reading and level.player.has_sword and level.player.controls_locked, "Dialogo de hallazgo bloquea controles")
	key("beta_interact")
	check(level.reading and level.letters == level.SWORD_TEXT.length(), "Primera E revela")
	key("beta_interact")
	check(not level.reading and not level.player.controls_locked and level.player.sword_selected, "Segunda E cierra sin cambiar arma")
	level.player.position = Vector2(140,100)
	key("beta_interact")
	check(not level.player.sword_selected and level.player.has_sword, "El arco sigue disponible")
	interact(Vector2(440,0))
	await settle()
	check(level.is_completed("lights2") and level.room.props[0].active, "Antorchas persisten al volver")
	interact(Vector2(-440,0))
	await settle()
	interact(Vector2.ZERO)
	check(not level.reading and level.room.find_prop("sword").active, "No duplica el hallazgo")
	level.player.take_damage(99)
	level.retry_room()
	await settle()
	check(level.player.has_sword and not level.player.is_dead, "Reintento conserva la espada")
	print("Hall II: ", checks, " checks, ", failures, " failures")
	quit(1 if failures else 0)
