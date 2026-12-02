# Backlog - primer ciclo

Actualizado: 2026-10-20. Autor autorizo beta jugable tras aprobar el plano. Entregada primera etapa; [informe Beta 0.2](Beta_0.2.md). Sin commits ni push. El nivel completo sigue siendo un objetivo incremental, no todo esta implementado.
Fuente de alcance publicable: [resumen de diseno](GDD_Publico.md). Las instrucciones y fuentes privadas completas se conservan localmente. Nada de esta tabla convierte una idea narrativa en canon.

| ID | Tarea pequena | Dependencia | Aceptacion verificable | Estado |
| --- | --- | --- | --- | --- |
| H0-01 | Leer fuentes, inspeccionar escenas/scripts/input/recursos/Git y ejecutar pruebas | Adjuntos del autor | Auditoria distingue codigo, objetivos y ausencias; importacion y 29 comprobaciones sin fallos | Hecho |
| H0-02 | Organizar GDD y alternativas | H0-01 | Vision, tabla de certeza, riesgos, tres conceptos con funcion de mazmorra/puzzles y backlog | Hecho |
| H0-03 | Registrar direccion propia del autor | Revision del autor | Solo arco al llegar, espada posterior, luz/oscuridad y mazmorra morada; conservar historial sin imponer A/B/C | Hecho |
| D1-01 | Proponer plano y primera sala | H0-03 | Recorrido conectado, retorno al sello, progresion de puzzles y separacion de confirmado/propuesto | Propuesta en Nivel_1.md |
| D1-02 | Revisar ritmo y situaciones recuperables | D1-01 | Resolver en papel caja bloqueada, carga insuficiente y reintento del jefe; decidir minijefe y absorcion sin inventar origen | Pendiente de revision |
| D1-03 | Bocetar caminos y puzzle de caja | Direccion del autor | Marcar suelo/huecos, origen/placa y salida siempre accesible; sala incompleta se reinicia al reentrar; completa conserva marca | Pendiente de boceto |
| D1-04 | Cerrar controles arcade y caidas | D1-03 | Dos acciones A/B, sin ataque/interaccion simultaneos; resolver cambio de arma y empuje; decidir bordes y recuperacion | En debate |
| D1-05 | Definir autoguardado por complecion | Reglas del autor | Aclarar persistencia al cerrar, punto de reaparicion y recompensas; conservar salas completas, reiniciar incompletas; carga 1/2 y llave coherentes, sin duplicacion | En debate |
| D1-06 | Dibujar cinco marcas y pista de palancas | Plano de dos halls | Cinco cuadrados; marca de combate por limos de su sala; pista en pared opcional, puzzle deducible tambien localmente; antorchas del Hall por precisar | Base aprobada; detalles pendientes |
| H1-01 | Alinear inicio con solo arco y preparar mensajes/tests | Diseno aprobado | Inicio sin espada y arco disponible; hallazgo posterior de espada pendiente del Hall II | Inicio implementado y probado; hallazgo pendiente |
| H1-02 | Crear arco/proyectil aislados | H1-01 | Disparo en ocho direcciones normalizadas; velocidad, alcance, dano y cadencia configurables; impacto en pared elimina proyectil; no golpea al dueno; un impacto por proyectil | Implementado, suite beta |
| H1-03 | Alternar armas y mostrar arma activa | H1-02 | Solo arco antes del hallazgo, ambas armas despues; propuesta Q alterna sin pisar WASD/Espacio/click/R; sin doble ataque ni cambio durante barrido; bloquear disparo tras muerte/victoria | Pendiente |
| H1-04 | Regresion y prueba manual del combate | H1-03 | Suites actualizadas conservan salud, reinicio y puerta; nuevos tests de cooldown, rango, colisiones y ocho direcciones; comprobar origen de cuerpo/colision/arma durante impulso; probar ergonomia manualmente | Pendiente |
| H2-01 | Sala pequena de cajas y placas | Enfoque aprobado | Empuje cardinal por pasos, placa, marca, reinicio al reentrar y salida accesible aun con caja mal colocada | Implementado y probado |
| H2-02 | Sala de interruptores o antorchas | H2-01 | Pista visible sin depender solo del color/sonido; respuesta a cada accion; solucion y reinicio probados; texto provisional | Primera etapa implementada y probada |
| H2-03 | Conectar salas, combate y salida | H2-02 y D1-05 | Referencias validas; completas conservadas e incompletas reiniciadas al morir/reentrar segun reglas aprobadas; recorrido sin softlocks; medir duracion manualmente | Futuro |
| N1-01 | Prototipar afinidades de limos/sombras | H1-04 y revision de diseno | Arco eficaz contra limo, atraviesa sombra sin dano; espada hiere sombra y hace poco dano a limo; respuesta visual distinta de fallo | Futuro, sin implementar |
| N1-02 | Prototipar carga y sello | N1-01 y reglas de carga aprobadas | Espada absorbe y muestra fuerza; sello consume carga una sola vez; se puede alcanzar carga suficiente sin farmear enemigos finitos | Futuro, sin implementar |
| N1-03 | Prototipar jefe final | N1-02 y encuentro revisado | Solo espada causa dano; proyectiles absorbibles recargan y aumentan dano; oportunidades repetibles, estados de muerte/reintento coherentes | Futuro, sin implementar |
| H3-01 | Pista/dialogo breve basado en datos | H2-03 y texto aprobado | Completar texto y cerrar en pulsaciones separadas; no atacar al avanzar; bloqueo/restauracion de jugador y enemigos comprobados; sin canon nuevo no aprobado | Pendiente |
| FIX-01 | Flechas contra limos en salto | Reporte del autor tras beta | Silueta y zona vulnerable sincronizadas; origen interior detectable; una flecha/un impacto; paredes siguen bloqueando; limos/minijefe en movimiento y distintas frecuencias fisicas probados | Corregido; 48 regresiones pasan a 30/60/120; pendiente prueba del autor |

### Corte beta entregado

Primera etapa conectada hasta Hall II: tutorial, Hall de ocho puertas, seis laterales, cinco objetivos con marcadores, minijefe y progreso por complecion en memoria. 60 comprobaciones nuevas mas 29 originales, todas pasan; capturas de cuatro salas revisadas. No se valida aun duracion ni balance con una persona.

Quedan pendientes: Hall II jugable y sus cuatro salas, espada/cambio de arma, afinidades, carga/llaves/sello/jefe final, persistencia en disco y controles definitivos. Las antorchas del Hall iluminan, no agregan requisito oculto; limos a saltos y huecos infranqueables son decisiones reversibles de prototipo.

## Protecciones para todas las tareas

- Conservar escenas y mapa actuales; trabajar en salas nuevas cuando corresponda.
- No introducir inventario, guardado ni gestores globales para resolver una sola sala.
- Reejecutar importacion y suites tras cada entrega de codigo; distinguir prueba automatica de revision visual.
- Actualizar GDD, resultados y pendientes al cerrar cada hito.
- No publicar Biblia/antecedentes privados ni hacer push sin autorizacion para la entrega correspondiente.

## Futuro, sin fecha ni compromiso de implementacion

Curacion y drops; pathfinding; NPC/misiones; biomas y jefes posteriores. Progreso por complecion en memoria ya implementado; persistencia en disco sigue pendiente de definir. Mejoras/economia de jarrones fuera del alcance base; conservarlas solo como historial de ideas.
