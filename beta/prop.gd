extends StaticBody2D

signal changed

var kind: String = "torch"
var active: bool = false
var moving: bool = false
var target_box: Node2D
var label: String = ""
var _clock: float = 0.0
var _light: PointLight2D

func _ready() -> void:
	collision_layer = 0
	collision_mask = 3
	if kind in ["box", "dummy"]:
		collision_layer = 1
		var shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(38, 38) if kind == "box" else Vector2(28, 30)
		shape.shape = rectangle
		add_child(shape)
	if kind == "torch":
		var gradient := Gradient.new()
		gradient.colors = PackedColorArray([Color(0.3, 0.95, 1.0, 0.8), Color(0.12, 0.5, 0.8, 0.0)])
		var texture := GradientTexture2D.new()
		texture.gradient = gradient
		texture.fill = GradientTexture2D.FILL_RADIAL
		texture.fill_from = Vector2(0.5, 0.5)
		texture.fill_to = Vector2(1.0, 0.5)
		texture.width = 128
		texture.height = 128
		_light = PointLight2D.new()
		_light.texture = texture
		_light.texture_scale = 2.5
		_light.color = Color("69dce8")
		_light.energy = 0.65
		add_child(_light)
	z_index = 2
	refresh()

func _process(delta: float) -> void:
	_clock += delta
	if kind == "torch" and active:
		queue_redraw()
	if kind == "plate" and is_instance_valid(target_box):
		var pressed: bool = not target_box.moving and position.distance_to(target_box.position) < 8.0
		if pressed != active:
			active = pressed
			refresh()
			changed.emit()

func refresh() -> void:
	if is_instance_valid(_light):
		_light.enabled = active
	queue_redraw()

func prompt() -> String:
	match kind:
		"torch": return "E  Encender antorcha" if not active else "Antorcha encendida"
		"lever": return "E  Accionar palanca" if not active else "Palanca activada"
		"box": return "E  Empujar caja (mira hacia ella)"
		"sword": return "" if active else "E  Recoger espada luminosa"
		"inscription": return "E  Observar inscripcion"
	return ""

func interact(player: Node2D) -> bool:
	if kind in ["torch", "lever"]:
		if not active:
			active = true
			refresh()
			changed.emit()
		return true
	if kind == "box":
		var toward_box: Vector2 = player.global_position.direction_to(global_position)
		if player.last_direction.normalized().dot(toward_box) < 0.65:
			return false
		return push(player.last_direction)
	return false

func push(direction: Vector2) -> bool:
	if moving:
		return false
	var step := Vector2(signf(direction.x), 0) if absf(direction.x) > absf(direction.y) else Vector2(0, signf(direction.y))
	if step == Vector2.ZERO or test_move(global_transform, step * 48.0):
		return false
	moving = true
	var tween := create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(self, "position", position + step * 48.0, 0.14)
	tween.tween_callback(func(): moving = false; changed.emit())
	return true

func take_damage(_amount: int = 1) -> void:
	if kind == "dummy":
		active = true
		refresh()
		changed.emit()

func _draw() -> void:
	var cyan := Color("79e9df") if active else Color("6b577b")
	match kind:
		"torch":
			draw_rect(Rect2(-8, -2, 16, 21), Color("887394"))
			draw_rect(Rect2(-12, -6, 24, 7), Color("46354e"))
			if active:
				var tip := -28.0 + sin(_clock * 7.0 + position.x) * 3.0
				draw_colored_polygon(PackedVector2Array([Vector2(-10, -7), Vector2(-7, -19), Vector2(0, tip), Vector2(8, -16), Vector2(10, -7), Vector2(0, -3)]), Color("46cce6"))
				draw_circle(Vector2(0, -11), 5.0, Color("cefff1"))
		"lever":
			draw_rect(Rect2(-17, 4, 34, 15), Color("77627e"))
			var end := Vector2(13 if active else -13, -20)
			draw_line(Vector2.ZERO, end, Color("c9b7a1"), 5.0)
			draw_circle(end, 7.0, cyan)
		"plate":
			draw_rect(Rect2(-23, -21, 46, 42), Color("251d30"))
			draw_rect(Rect2(-19, -17, 38, 34), cyan, false, 3.0)
			draw_rect(Rect2(-10, -9, 20, 18), Color("58605f") if active else Color("51415e"))
		"box":
			draw_rect(Rect2(-19, -16, 38, 38), Color("181224"))
			draw_rect(Rect2(-19, -23, 38, 38), Color("86644e"))
			draw_rect(Rect2(-19, -23, 38, 38), Color("bc9771"), false, 3.0)
			draw_line(Vector2(-15, -19), Vector2(15, 11), Color("bd9a74"), 4.0)
			draw_line(Vector2(15, -19), Vector2(-15, 11), Color("bd9a74"), 4.0)
		"dummy":
			draw_line(Vector2(0, -30), Vector2(0, 18), Color("b48d6c"), 7.0)
			draw_line(Vector2(-19, -7), Vector2(19, -7), Color("b48d6c"), 6.0)
			draw_circle(Vector2(0, -29), 12.0, Color("bda17a"))
			draw_circle(Vector2(0, -10), 6.0, cyan)
		"sword":
			draw_rect(Rect2(-26, 2, 52, 14), Color("816f99"))
			if not active:
				draw_colored_polygon(PackedVector2Array([Vector2(-4,-4),Vector2(-4,-36),Vector2(0,-45),Vector2(4,-36),Vector2(4,-4)]), Color("adffea"))
				draw_line(Vector2(-10,-5),Vector2(10,-5),Color("e5be7a"),4)
				draw_line(Vector2(0,-4),Vector2(0,4),Color("e5be7a"),4)
		"inscription":
			draw_rect(Rect2(-64, -24, 128, 48), Color("4a365a"))
			for i in 4:
				var x := -43.0 + i * 28.0
				draw_line(Vector2(x, 11), Vector2(x + (6 if i % 2 == 0 else -6), -12), Color("a69ab9"), 3.0)
