# ZorVaKQuest

Juego personal top-down en Godot 4. Vision aprobada: aventura RPG original de exploracion, combate y puzzles protagonizada por ZorVaK, el Ranger viajero dimensional. El prototipo actual usa recursos provisionales; no representa aun todo el diseno aprobado.

## Diseno y fuentes de verdad

- [Diseno publico](docs/GDD_Publico.md): vision, decisiones aprobadas y diferencias frente al estado jugable.
- Biblia v0.1 y GDD completo: fuentes de trabajo privadas conservadas localmente, excluidas del repositorio publico. No se publican sus antecedentes biograficos.
- [Backlog verificable](docs/Backlog.md): dependencias y criterios de aceptacion.

La aclaracion mas reciente del autor cambia el inicio: solo arco al llegar, espada luminosa encontrada en la mazmorra. La nueva beta implementa la primera etapa con arco; el hallazgo de espada se juega ahora en el segundo Hall. El [plano aprobado del Nivel 1](docs/Nivel_1.md) describe tambien partes aun no implementadas. Las fuentes privadas conservan las decisiones anteriores como historial; las instrucciones y aclaraciones actuales prevalecen.

## Probar la beta (arranque actual)

Abre el `project.godot` de la raiz y pulsa **F5**: arranca `beta/nivel_1.tscn`.

- WASD/flechas: mover y orientar. Espacio/click: usar el arma activa. E: interactuar, empujar cajas o atravesar puertas. TAB: plano. R tras morir: reintentar sala.
- Llegada con dummy y mecanismos, Hall de ocho puertas, cinco salas con objetivo y una misteriosa, cinco marcas y minijefe limo.
- Tras el minijefe, entra por el suroeste del Hall II. Resuelve las tres brasas (este, oeste, sur), entra al pedestal y recoge la espada con E. El texto aparece letra a letra: E revela el texto restante, otra E cierra. Lejos de objetos y puertas, E alterna arco y espada. El arma se conserva al reintentar. Las sombras, las medias llaves y el jefe final siguen pendientes.
- Salas completas se conservan al morir **solo durante esta partida**, sin guardado en disco. Incompletas se reinician al reentrar. Sin caidas ni mejoras de armas; arte provisional.
- [Informe, controles, supuestos, archivos y pruebas](docs/Beta_0.2.md).

Las salas beta se generan al ejecutar; para probarlas usa F5, no solo la vista 2D del editor. El prototipo anterior sigue disponible en `mundo.tscn` con F6.

## Versiones del repositorio

Preparacion de una primera release publica: [guia para Beta 0.5](docs/Publicar_Beta_0.5.md). Licencia, titular y modelo de publicacion pendientes de confirmar; aun no hay ejecutable exportado ni release creada. La Biblia local queda excluida de nuevas adiciones por `.gitignore`; revisar tambien documentos que repitan antecedentes privados.

- `main`: version nueva con salud, persecucion, puerta y salida. Proyecto unificado en la raiz.
- `beta-0.1`: version original que se abria antes de la unificacion, con espada y un enemigo, sin las mecanicas nuevas. Tambien se abre desde el `project.godot` de la raiz.

Guarda tus cambios antes de cambiar de rama y cierra Godot para no mezclar escenas abiertas de distintas versiones.

## Probar el prototipo anterior (conservado)

1. Usa la carpeta principal del repositorio: `C:\Users\ZorVa\Desktop\Proyectos\ZorVaKQuest`. El proyecto actualizado ya esta aqui; no hay que copiarlo a otra subcarpeta.
2. Abre `mundo.tscn` y pulsa F6. F5 abre ahora la beta nueva.
3. Muevete con WASD o flechas. Recoge la espada al noroeste, en (-307, -546).
4. Ataca con Espacio/click izquierdo. Derrota a los dos enemigos rojos.
5. La puerta dorada del recinto al noreste se abre cuando ambos mueren. Entra en el cuadrado verde para terminar.
6. R o el boton de la interfaz reinician tras muerte o victoria.

## Implementado en el prototipo anterior

- Movimiento normalizado en 8 direcciones y memoria de direccion.
- Barrido de espada de 120 grados y un impacto por enemigo por ataque.
- Impulso visual de 6 pixeles al atacar, con regreso a la posicion base. Solo se desplaza Sprite2D: el cuerpo, su CollisionShape2D y el origen de la hitbox del arma permanecen en su sitio. La espada mantiene su rotacion de ataque normal.
- Tres corazones, daño por contacto, invulnerabilidad de un segundo, parpadeo y muerte.
- Dos enemigos con deteccion por distancia y linea de vision, movimiento con colisiones y vida configurable.
- Puerta con colision real, contador de enemigos, salida y estado de victoria.
- Reinicio restaura jugador, objetos, enemigos y puerta.
- Mensajes de objetivo en HUD; recogida y daño independientes de nombres.

El TileMap original se conserva. Se añadio un muro independiente y una puerta para crear un pequeño recinto de salida conectado al mapa.

## Ajustes en el Inspector

Jugador: `speed`, `max_health`, `invulnerability_seconds`, `attack_visual_distance`.
Enemigos: `max_health`, `contact_damage`, `chase_speed`, `detection_radius`.
Mundo: `enemy_paths`, lista de enemigos requeridos para abrir la puerta. Si añades enemigos al objetivo, incluyelos en esta lista.

La persecucion actual no busca rutas alrededor de obstaculos. Los enemigos se detienen si una pared bloquea la vista y pueden atascarse en geometria compleja; un sistema de navegacion queda pendiente. Tampoco estan implementados aun los drops de curacion ni las cajas de dialogo narrativo.

## Archivos

| Archivo | Funcion |
| --- | --- |
| player.gd | Movimiento, combate, impulso visual, salud y estados finales. |
| enemy_budy.gd | Persecucion, contacto, daño y señal defeated. |
| world.gd | Cuenta enemigos y abre la puerta. |
| door.gd | Desactiva colision y visual de la puerta. |
| exit.gd | Completa el nivel al entrar con la puerta abierta. |
| hud.gd | Corazones, objetivos y reintento. |
| espada_item.gd | Recogida de espada. |

## Validacion

Validacion historica de la primera etapa: 137 comprobaciones automaticas: 13 originales de salud/combate, 16 originales de progresion, 60 de la beta y 48 de impactos contra limos. La suite de impactos tambien pasa a 30 y 120 pasos fisicos/s sin cambiar la configuracion del juego. Revision de capturas reales de cuatro salas beta, no una partida manual completa. Detalle en `docs/Beta_0.2.md`.

```powershell
godot --headless --path . --script res://tests/smoke.gd
godot --headless --path . --script res://tests/progression.gd
godot --headless --path . --script res://tests/beta.gd
godot --headless --path . --script res://tests/arrow_hits.gd
godot --headless --path . --script res://tests/hall2.gd
```

El proyecto declara 4.7 en config/features; no se cambio esa configuracion. Usa preferentemente la version con la que trabajabas.

## Guardar este avance en tu repo existente

Desde la carpeta que contiene project.godot, revisa primero los cambios. No usar `git add .` ni `git add -A` antes de revisar privacidad, licencia y archivos de la entrega:

```powershell
git status --short
git diff
git diff --cached
```

Despues se seleccionan explicitamente los archivos publicables, se revisa el diff preparado y se confirma commit/publicacion. El .gitignore excluye .godot, exportaciones, Biblia y GDD privados; no elimina contenido ya rastreado ni historial. Conserva escenas, recursos originales y archivos .uid. Un respaldo del codigo en GitHub no implica crear una release ni publicar los archivos privados.
