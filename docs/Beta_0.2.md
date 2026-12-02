# Beta 0.2 - primera etapa jugable

Entrega local autorizada por el autor tras aprobar el mapa. Corte incremental, no Nivel 1 completo. No se hicieron commits ni push; no se modificaron los textos de la Biblia ni el Prompt Maestro.

## Como abrirla

1. Abrir el `project.godot` de la raiz del repositorio y pulsar **F5**. El arranque ahora es `res://beta/nivel_1.tscn`.
2. Si Godot ya estaba abierto, detener cualquier partida y dejar que recargue los archivos externos. No guardar escenas antiguas sobre los archivos nuevos.
3. El prototipo anterior sigue intacto: abrir `mundo.tscn` y usar **F6** para probarlo por separado.

Las habitaciones beta se construyen al ejecutar a partir de `beta/rooms.gd`; el editor de `beta/nivel_1.tscn` no muestra un TileMap pintado. Es una herramienta de prototipado para ajustar medidas y objetos, no una sustitucion del mapa original.

## Controles provisionales (dos acciones de juego)

| Accion | Control |
| --- | --- |
| Movimiento y apuntado | WASD / flechas; la ultima direccion determina hacia donde dispara |
| A: disparar arco | Espacio / click izquierdo |
| B: interactuar, empujar caja o atravesar puerta | E, cerca del objeto/umbral |
| Plano de la primera etapa | TAB, tambien lo cierra |
| Reintentar tras morir | R |

Para empujar, colocarse detras de la caja, mirar hacia ella y pulsar E por cada paso. El empuje es cardinal, no diagonal. No se cambia de arma en este corte: aun no se obtiene espada. A/B son nombres logicos de acciones, no soporte de mando validado.

## Que se puede completar

- **Llegada:** disparar al dummy, encender una antorcha, accionar una palanca y llevar la caja hasta la placa. Eso abre la puerta norte.
- **Hall I:** ocho puertas, seis laterales, antorchas cian y algunos limos. Cinco cuadrados junto a la salida indican objetivos completados.
- **Cajas:** rodear la grieta y llevar la caja a la placa. Si se atasca, salir por la puerta y volver a entrar.
- **Palancas:** patron provisional 1 -> 3 -> 2 visible en su propia sala; equivocarse devuelve las tres al inicio.
- **Antorchas:** encender tres llamas alrededor de un hueco.
- **Limos:** derrotar los tres de esa sala. Los limos del Hall no cuentan.
- **Mixta:** derrotar sus limos y activar la palanca, en cualquier orden.
- **Misteriosa:** inscripcion opcional en la pared, sin marca. La sala de palancas no requiere haberla visitado; texto e inscripcion son provisionales.
- **Salida del Hall:** cinco marcas permiten pasar al minijefe limo. Tras derrotarlo se abre el paso al segundo Hall.
- **Hall II:** punto final de este corte; cuatro accesos decorativos cerrados anuncian espacio para la siguiente entrega. No son habitaciones jugables todavia.

## Supuestos reversibles de esta entrega

- Huecos infranqueables para jugador, cajas y limos, sin caidas ni penalizacion. Las flechas pasan sobre ellos, pero chocan con paredes, cajas y cuerpos.
- Limos con salto breve, preparacion y pausa; no atraviesan grietas. Dan un punto de dano por contacto y respetan invulnerabilidad. Su movimiento es simple, sin pathfinding.
- Arco de dano 1, alcance 660, velocidad 560 y cadencia 0.34 s. Limos normales: vida 2; minijefe: vida 9. Son valores de prueba, no balance final. Sin municion finita, moneda ni mejoras.
- Las antorchas del Hall empiezan encendidas como iluminacion: no agregan una sexta marca ni un requisito secreto. Su puzzle futuro sigue por decidir.
- Salas completas conservadas **durante la partida actual**. Salas incompletas se reconstruyen al salir/reentrar o reintentar tras morir. Los limos del Hall reaparecen al volver porque no son una sala con objetivo.
- Morir permite reintentar en la entrada usada para acceder a la sala, con tres corazones y un segundo de invulnerabilidad. No borra objetivos completados.
- Cerrar la partida pierde este progreso: **no hay guardado en disco**. Se pospone hasta decidir persistencia y reglas finales. El comportamiento se explica aqui para no confundir estado de sesion con autoguardado completo.
- TAB bloquea movimiento/disparos, pausa limos y flechas; no es un menu de guardado.
- Arte propio provisional: figura formal con visor, limos dibujados, piedra morada y luces cian. No se ha convertido el retrato del autor en sprite definitivo ni importado recursos de otras franquicias.
- No hay cinematica de caida/portal en este corte: se empieza ya en el punto de llegada.

## Organizacion del codigo

| Archivo | Responsabilidad |
| --- | --- |
| `beta/nivel_1.tscn`, `beta/level.gd` | Entrada, transiciones, estado de sesion y reintento. Sin autoload ni sistema global nuevo. |
| `beta/rooms.gd` | Datos de conexiones, objetivos, medidas y posiciones. |
| `beta/room.gd` | Construccion de geometria/colision, objetivos locales, umbrales y marcadores. |
| `beta/prop.gd` | Antorcha, palanca, caja/placa, dummy e inscripcion. |
| `beta/player.tscn`, `beta/player.gd` | Especializacion del jugador existente para arco y controles de beta. Reutiliza movimiento, salud e invulnerabilidad de `player.gd`. |
| `beta/arrow.tscn`, `beta/arrow.gd` | Proyectil con raycast entre posiciones para no atravesar paredes por velocidad; excluye dueno y tiene alcance limitado. |
| `beta/slime.gd` | Especializacion del enemigo existente: conserva salud, senal de derrota y vision; cambia movimiento/contacto y representacion. |
| `beta/hud.gd` | Salud, controles, interacciones, objetivos y plano. |
| `beta/ranger.svg` | Silueta temporal propia, no arte final. |

Los scripts/escenas originales de jugador, espada, enemigo y mundo no se reescriben. La configuracion cambia solo arranque, tamano/stretch de ventana y tres acciones auxiliares; se conserva 4.7 y renderer Mobile.

## Pruebas ejecutadas

Godot instalado: **4.7.2**, renderer Mobile. Importacion y arranque headless sin errores en el corte probado.

```powershell
godot --headless --path . --editor --import --quit
godot --headless --path . --script res://tests/smoke.gd
godot --headless --path . --script res://tests/progression.gd
godot --headless --path . --script res://tests/beta.gd
```

- Originales: smoke **13/13**, progression **16/16**.
- Beta: **60/60** comprobaciones. Incluyen disparo real contra dummy y minijefe, colision/alcance, ocho direcciones normalizadas, impulso visual sin mover cuerpo, puzzles fisicos, caja atascada junto a salida, cinco marcas, transicion, dano/invulnerabilidad y reinicio con progreso de sesion.
- Las pruebas automatizan posiciones y algunas acciones; no equivalen a una partida completa de una persona ni validan duracion o balance.
- Revision visual de capturas reales de llegada, Hall I, cajas y Hall II con Vulkan/Mobile en GTX 1650. Se corrigio encuadre para que el HUD no tape el tutorial. No se verifico un recorrido manual completo ni un mando.

Capturas reproducibles (requiere render real, no headless):

```powershell
godot --path . --resolution 1152x768 --script res://tests/beta_capture.gd
```

Se guardan por defecto en `user://beta_captures`; se puede pasar `-- --output=C:/ruta/capturas`. No se incluyen capturas temporales en el repositorio.

## Correcciones posteriores

### Correccion acotada: flechas contra limos en salto

Tras probar la beta, el autor reporto flechas que atravesaban limos/minijefe. Ademas aclaro que esperaba una primera prueba mas pequena, centrada en el lobby: las siguientes entregas se limitan a una mecanica/correccion por vez. No se ampliaron salas ni sistemas en esta correccion.

Se reprodujeron dos causas: el dibujo subia al saltar mientras el circulo de movimiento permanecia en los pies, y el raycast ignoraba colisiones cuando empezaba dentro de un cuerpo. Las ocho comprobaciones iniciales de reproduccion fallaban antes de corregirlo.

- `beta/slime.gd`: nueva zona vulnerable Area2D que comparte posicion/escala con el dibujo del salto y contraccion. La colision de movimiento permanece igual. El salto no otorga invulnerabilidad.
- `beta/arrow.gd`: detecta esa zona y origen interior (`hit_from_inside`), ignora el circulo de movimiento del limo para no producir impactos invisibles bajo el dibujo y conserva prioridad del obstaculo mas cercano. Una flecha sigue causando como maximo un impacto.
- Mascaras: 1 cuerpos/obstaculos (capa 1 del editor), 2 huecos (capa 2), 4 zona vulnerable del limo (capa 3). Solo la flecha consulta tambien esa zona; no se cambian controles, velocidad, dano, vida ni frecuencia fisica del proyecto.
- `tests/arrow_hits.gd`: 48 comprobaciones, todas pasan a 60 pasos fisicos/s y tambien a 30 y 120. Incluye origen interior, silueta elevada, contraccion, diagonales, pared interpuesta y limos/minijefe saltando con movimiento real. Las 60 pruebas beta y las 29 originales siguen pasando.

```powershell
godot --headless --path . --script res://tests/arrow_hits.gd
godot --headless --path . --script res://tests/arrow_hits.gd -- --ticks=30
godot --headless --path . --script res://tests/arrow_hits.gd -- --ticks=120
```

Validacion automatizada de la correccion; falta que el autor vuelva a probar su situacion concreta. Las pruebas anteriores del minijefe inmovilizaban al enemigo y no cubrian este fallo visual. No se reinicia una partida abierta automaticamente: volver a ejecutar para cargar la correccion pierde el progreso de sesion, porque no hay guardado en disco.

Mensaje de commit sugerido, sin ejecutarlo: `Corregir impactos de flechas contra limos durante el salto`.

## Proxima entrega (sin implementar en esta correccion)

Probar con el autor este recorrido y ajustar lectura/medidas/controles. Despues avanzar por salas del Hall II: antorchas/espada, afinidades de sombras, mitades de llave y carga, bloqueo final y jefe, cada bloque con pruebas. No afirmar que ya estan implementados por aparecer en el boceto.

Mensaje de commit propuesto para cuando el autor quiera guardarlo: `Agregar beta jugable de primera etapa con arco, puzzles y cinco marcas`.
