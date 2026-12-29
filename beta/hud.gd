extends Control

var level: Node2D
var _font: Font = ThemeDB.fallback_font

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _text(position: Vector2, text: String, font_size: int = 18, color: Color = Color("e0d6eb")) -> void:
	draw_string(_font, position, text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, color)

func _draw() -> void:
	if not is_instance_valid(level.player) or not is_instance_valid(level.room):
		return
	var viewport := get_viewport_rect().size
	draw_rect(Rect2(0, 0, viewport.x, 88), Color(0.055, 0.04, 0.09, 0.94))
	draw_line(Vector2(0, 88), Vector2(viewport.x, 88), Color("604575"), 2.0)
	_text(Vector2(24, 27), "ZORVAKQUEST  /  HALL II", 14, Color("7edfd9"))
	_text(Vector2(24, 59), level.room.data.title, 23)
	for i in level.player.max_health:
		var center := Vector2(viewport.x - 125 + i * 30, 34)
		var heart := PackedVector2Array([center + Vector2(0, 10), center + Vector2(-12, -1), center + Vector2(-11, -9), center + Vector2(-5, -12), center + Vector2(0, -7), center + Vector2(5, -12), center + Vector2(11, -9), center + Vector2(12, -1)])
		draw_colored_polygon(heart, Color("e16c92") if i < level.player.health else Color("45334e"))
	_text(Vector2(viewport.x - 255, 72), "%s   |   MARCAS %d/5" % [("ESPADA" if level.player.sword_selected else "ARCO"), level.mark_count()], 17, Color("b7b0ca"))
	draw_rect(Rect2(0, viewport.y - 100, viewport.x, 100), Color(0.055, 0.04, 0.09, 0.94))
	_text(Vector2(24, viewport.y - 72), "WASD / Flechas: mover   ·   A: Espacio / click   ·   B: E   ·   TAB: plano", 16, Color("9e92ae"))
	# El texto descriptivo se ajusta al ancho, sin necesitar una resolucion fija.
	draw_multiline_string(_font, Vector2(24, viewport.y - 43), level.room.data.hint, HORIZONTAL_ALIGNMENT_LEFT, viewport.x - 48, 17, -1, Color("d0bedf"))
	var nearby: Dictionary = level.room.nearby(level.player)
	if not nearby.is_empty() and not level.player.is_dead and not level.show_map:
		var prompt: String = nearby.text
		var width := minf(_font.get_string_size(prompt, HORIZONTAL_ALIGNMENT_LEFT, -1, 19).x + 40, viewport.x - 40)
		var origin := Vector2((viewport.x - width) / 2.0, viewport.y - 160)
		draw_style_box(_panel(Color("193b42"), Color("659ba6")), Rect2(origin, Vector2(width, 40)))
		_text(origin + Vector2(18, 27), prompt, 19, Color("bff9ee"))
	if not level.message.is_empty() and not level.player.is_dead:
		var rect := Rect2(24, 105, viewport.x - 48, 64)
		draw_style_box(_panel(Color("211c32"), Color("615177")), rect)
		draw_multiline_string(_font, rect.position + Vector2(16, 25), level.message, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 32, 17, -1, Color("c6ebdf"))
	if level.player.is_dead:
		draw_rect(Rect2(Vector2.ZERO, viewport), Color(0.04, 0.02, 0.07, 0.78))
		_text(Vector2(viewport.x / 2.0 - 130, viewport.y / 2.0 - 18), "HAS CAIDO", 36, Color("ecb6c9"))
		_text(Vector2(viewport.x / 2.0 - 235, viewport.y / 2.0 + 28), "R: reintentar · Se conservan las salas completas", 20)
	if level.reading:
		var box := Rect2(16, viewport.y - 150, viewport.x - 32, 138)
		draw_style_box(_panel(Color("181525"), Color("83cabd")), box)
		_text(box.position + Vector2(18,29), "ESPADA LUMINOSA", 18, Color("adffea"))
		draw_multiline_string(_font, box.position + Vector2(18,62), level.SWORD_TEXT.left(int(level.letters)), HORIZONTAL_ALIGNMENT_LEFT, box.size.x-36, 18)
		_text(box.position + Vector2(18,116), "E: continuar", 16)
	if level.show_map:
		_draw_map(viewport)

func _panel(fill: Color, border: Color) -> StyleBoxFlat:
	var panel := StyleBoxFlat.new()
	panel.bg_color = fill
	panel.border_color = border
	panel.set_border_width_all(1)
	panel.set_corner_radius_all(6)
	return panel

func _draw_map(viewport: Vector2) -> void:
	draw_rect(Rect2(Vector2.ZERO, viewport), Color(0.04, 0.025, 0.07, 0.97))
	var center := viewport / 2.0 + Vector2(0, 60)
	if level.room_id in ["hall2","lights2","shrine"]:
		_text(Vector2(28,40), "PLANO · SEGUNDA ETAPA", 24, Color("a6efdf"))
		var ids := ["shrine","lights2","hall2"]
		for i in ids.size():
			var id: String = ids[i]
			var pos := viewport / 2.0 + Vector2((i-1)*190,0)
			if i < 2:
				draw_line(pos,pos+Vector2(190,0),Color("594468"),4)
			var rect := Rect2(pos-Vector2(76,24),Vector2(152,48))
			draw_rect(rect,Color("30253d"))
			draw_rect(rect,Color("ebd397") if level.room_id == id else Color("756086"),false,2)
			_text(pos+Vector2(-62,6), ["Pedestal","Tres brasas","Hall II"][i] if level.visited.has(id) else "?", 17)
		return
	var positions := {"arrival": Vector2(0, 185), "hall": Vector2.ZERO, "mixed": Vector2(-200, -100), "empty": Vector2(-200, 0), "boxes": Vector2(-200, 100), "torches": Vector2(200, -100), "slimes": Vector2(200, 0), "lever": Vector2(200, 100), "miniboss": Vector2(0, -205), "hall2": Vector2(0, -290)}
	for id in positions:
		if id not in ["hall", "arrival", "miniboss", "hall2"]:
			draw_line(center + Vector2(0, positions[id].y), center + positions[id], Color("594468"), 4)
		elif id != "hall":
			draw_line(center, center + positions[id], Color("594468"), 4)
	for id in positions:
		var rect := Rect2(center + positions[id] - Vector2(75, 27), Vector2(150, 54))
		if id == "hall":
			rect = Rect2(center - Vector2(75, 137), Vector2(150, 274))
		draw_rect(rect, Color("2e243d") if level.visited.has(id) else Color("1b1525"))
		draw_rect(rect, Color("83ecdb") if level.is_completed(id) else Color("756086"), false, 2)
		if id == level.room_id:
			draw_rect(rect.grow(4), Color("ebd397"), false, 3)
		var names := {"arrival": "Llegada", "hall": "Hall I", "mixed": "Limo + palanca", "empty": "Misteriosa", "boxes": "Cajas", "torches": "Antorchas", "slimes": "Limos", "lever": "Palancas", "miniboss": "Minijefe", "hall2": "Hall II"}
		_text(center + positions[id] + Vector2(-66, 6), names[id], 16)
	_text(Vector2(28, 40), "PLANO · PRIMERA ETAPA", 24, Color("a6efdf"))
	_text(Vector2(28, 70), "TAB: volver   ·   Dorado: tu sala   ·   Cian: objetivo completado", 17)
