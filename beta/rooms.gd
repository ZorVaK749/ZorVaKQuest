extends RefCounted

# Datos de salas. Geometria provisional, sin significado narrativo nuevo.
const MARK_ROOMS := ["boxes", "lever", "torches", "slimes", "mixed"]
const TITLES := {
	"arrival": "UMBRAL DE LLEGADA", "hall": "PRIMER HALL", "boxes": "EL PESO DEL CAMINO",
	"lever": "TRES PALANCAS", "torches": "LUCES EN LA PIEDRA", "slimes": "SALA DE LIMOS",
	"mixed": "ENTRE SALTOS Y MECANISMOS", "empty": "UNA PARED EN SILENCIO",
	"miniboss": "GUARDIAN DEL PASILLO", "hall2": "SEGUNDO HALL", "lights2": "TRES BRASAS", "shrine": "PEDESTAL DE LUZ"
}

static func get_room(id: String) -> Dictionary:
	var data := {"id": id, "title": TITLES.get(id, id), "size": Vector2(960, 624), "doors": [], "holes": [], "props": [], "enemies": [], "hint": ""}
	match id:
		"arrival":
			data.doors = [door(Vector2(0, -312), "hall", Vector2(0, 432), "Al primer Hall", "arrival")]
			data.props = [prop("dummy", Vector2(-288, -96)), prop("torch", Vector2(-96, -96)), prop("lever", Vector2(96, -96)), prop("box", Vector2(-144, 144)), prop("plate", Vector2(144, 144))]
			data.holes = [Rect2(-48, 0, 96, 48)]
			data.hint = "Dispara al dummy. Enciende la antorcha, acciona la palanca y lleva la caja a la placa."
		"hall":
			data.size = Vector2(720, 1056)
			data.doors = [door(Vector2(0, 528), "arrival", Vector2(0, -216), "Llegada"), door(Vector2(0, -528), "miniboss", Vector2(0, 216), "Pasillo del minijefe", "marks")]
			for entry in [["mixed", -1, -336], ["empty", -1, 0], ["boxes", -1, 336], ["torches", 1, -336], ["slimes", 1, 0], ["lever", 1, 336]]:
				data.doors.append(door(Vector2(360 * entry[1], entry[2]), entry[0], Vector2(-384 * entry[1], 0), TITLES[entry[0]]))
			data.holes = [Rect2(-312, -216, 96, 96), Rect2(216, 144, 96, 96)]
			for y in [-432, -168, 168, 432]:
				data.props.append(prop("torch", Vector2(-312, y), true))
				data.props.append(prop("torch", Vector2(312, y), true))
			data.enemies = [Vector2(-96, -144), Vector2(96, 168)]
			data.hint = "Cinco salas, cinco marcas en la puerta norte. La sala misteriosa es opcional."
		"boxes":
			data.doors = [door(Vector2(480, 0), "hall", Vector2(-264, 336), "Volver al Hall")]
			data.props = [prop("box", Vector2(-192, 144)), prop("plate", Vector2(192, -144))]
			data.holes = [Rect2(-96, -96, 192, 240), Rect2(-384, -240, 96, 96)]
			data.hint = "Rodea la grieta por abajo o por arriba. Si atascas la caja, sal y vuelve a entrar."
		"lever":
			data.doors = [door(Vector2(-480, 0), "hall", Vector2(264, 336), "Volver al Hall")]
			data.props = [prop("lever", Vector2(-192, -96)), prop("lever", Vector2(0, -96)), prop("lever", Vector2(192, -96))]
			data.holes = [Rect2(-144, 48, 288, 96)]
			data.hint = "Grabado sobre las palancas: 1 → 3 → 2. Un error devuelve las tres al inicio."
		"torches":
			data.doors = [door(Vector2(-480, 0), "hall", Vector2(264, -336), "Volver al Hall")]
			data.props = [prop("torch", Vector2(-288, -192)), prop("torch", Vector2(288, -192)), prop("torch", Vector2(288, 192))]
			data.holes = [Rect2(-144, -96, 288, 192)]
			data.hint = "Tres llamas, una marca. Recorre los bordes de la grieta."
		"slimes":
			data.doors = [door(Vector2(-480, 0), "hall", Vector2(264, 0), "Volver al Hall")]
			data.enemies = [Vector2(-48, -144), Vector2(192, 0), Vector2(48, 144)]
			data.holes = [Rect2(240, -240, 96, 96), Rect2(-144, 144, 96, 96)]
			data.hint = "Derrota a los tres limos de esta sala. Los del Hall no cuentan para esta marca."
		"mixed":
			data.doors = [door(Vector2(480, 0), "hall", Vector2(-264, -336), "Volver al Hall")]
			data.props = [prop("lever", Vector2(-288, -192))]
			data.enemies = [Vector2(-144, 0), Vector2(144, 144)]
			data.holes = [Rect2(-96, -192, 192, 144)]
			data.hint = "Elimina a los limos y activa la palanca. Puedes retirarte por la misma puerta."
		"empty":
			data.doors = [door(Vector2(480, 0), "hall", Vector2(-264, 0), "Volver al Hall")]
			data.props = [prop("inscription", Vector2(0, -216))]
			data.holes = [Rect2(-384, -192, 96, 96)]
			data.hint = "La piedra conserva un dibujo. No hay una sexta marca."
		"miniboss":
			data.size = Vector2(720, 624)
			data.doors = [door(Vector2(0, 312), "hall", Vector2(0, -432), "Volver al Hall"), door(Vector2(0, -312), "hall2", Vector2(0, 168), "Al segundo Hall", "miniboss")]
			data.enemies = [Vector2(0, -120)]
			data.hint = "El guardian prepara cada salto. Dispara y aprovecha su pausa al aterrizar."
		"hall2":
			data.size = Vector2(720, 624)
			data.doors = [door(Vector2(0, 312), "miniboss", Vector2(0, -216), "Volver al pasillo"), door(Vector2(-360, 120), "lights2", Vector2(372, 0), "Tres brasas")]
			data.props = [prop("torch", Vector2(-288, -192), true), prop("torch", Vector2(288, -192), true)]
			data.hint = "La puerta suroeste conduce a las brasas."
		"lights2":
			data.doors = [door(Vector2(480, 0), "hall2", Vector2(-240, 120), "Hall II"), door(Vector2(-480, 0), "shrine", Vector2(372, 0), "Pedestal", "lights2")]
			data.props = [prop("torch", Vector2(216, -150)), prop("torch", Vector2(-210, -150)), prop("torch", Vector2(-160, 165))]
			data.holes = [Rect2(-60,-160,120,280)]
			data.hint = "Grabado en la piedra: alba (este), ocaso (oeste), ceniza (sur). Enciende las tres en orden."
		"shrine":
			data.doors = [door(Vector2(480, 0), "lights2", Vector2(-370, 0), "Tres brasas")]
			data.props = [prop("sword", Vector2.ZERO)]
			data.hint = "Acercate al pedestal y pulsa E."
	return data

static func prop(kind: String, position: Vector2, active: bool = false) -> Dictionary:
	return {"kind": kind, "position": position, "active": active}

static func door(position: Vector2, target: String, spawn: Vector2, label: String, requirement: String = "") -> Dictionary:
	return {"position": position, "target": target, "spawn": spawn, "label": label, "requirement": requirement}
