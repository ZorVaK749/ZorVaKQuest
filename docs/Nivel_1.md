# Nivel 1 - plano de diseno v0.3

Revision: 2026-10-20. Solo diseno y documentacion; sin codigo, commits ni publicaciones.

**Actualizacion de entrega:** el autor autorizo comenzar una beta jugable. La primera etapa esta implementada por separado en `beta/nivel_1.tscn`; ver [informe Beta 0.2](Beta_0.2.md). Las restricciones de "solo diseno" de esta revision quedan como historial, no como prohibicion vigente de esta entrega. Este documento sigue describiendo el nivel completo objetivo, no todo lo que ya se puede jugar.

## Maqueta visual

[Abrir boceto beta del mapa completo](bocetos/Nivel_1_beta.html). Archivo HTML local con plano SVG, zoom y etiquetas ocultables; no requiere instalacion ni conexion. Es una maqueta visual, no una beta jugable. Posiciones de huecos, objetos y enemigos son propuestas para revisar; no confirman soluciones de puzzles ni cambios al canon. Se conserva Godot intacto. El HTML contiene solo presentacion del plano, sin sistemas de juego.

Estado: estructura de dos halls precisada por el autor; detalles geometricos y balance pendientes. No es un nivel implementado. Sin nombre canonico para la mazmorra ni explicacion de su origen. No autoriza empezar codigo. Esta revision sustituye el anterior recorrido lineal y su atajo entre etapas.

**Mapa base aprobado por el autor**, con intercambio de ubicacion de Espada y Sombras A: espada en el lateral izquierdo cercano a la llegada al Hall 2; Sombras A al fondo derecho. No se impone un orden de exploracion. La pista opcional esta en la pared, no en una hoja. Esta aprobacion no cierra balance, controles, caidas ni todos los patrones de combate.

## 1. Base del autor

- Llegada a traves de un portal y caida dentro de una mazmorra, solo con arco.
- Vista superior, habitaciones conectadas y progresion mediante combate y puzzles. Piedra morada, luz azul/cian; recursos y composiciones propios.
- Limos al principio: vulnerables al arco. Segunda etapa con puzzles, hallazgo de espada y seres sombrios.
- Las flechas atraviesan sombras sin danarlas. La espada luminosa las alcanza, pero hace muy poco dano a limos.
- La espada absorbe poder y recupera fuerza. Abrir el sello de la sala final consume toda su carga. Solo ella dana al jefe final; ciertos proyectiles de este permiten recargarla y aumentar su dano.
- Regla narrativa suficiente: luz contra oscuridad. No explicar origen ni relacion cosmologica.
- Conservar el diseno del protagonista del autor, incluido vestuario formal; no convertirlo en un caballero con armadura por defecto.
- **Inspiracion principal confirmada:** Princess Quest de FNaF: Security Breach, en perspectiva, lectura espacial, habitaciones, exploracion, atmosfera y mecanismos; sin copiar mapas, personajes o recursos.
- Llegada con dummy y ejemplos de antorcha, palanca y caja/placa. Resolver esos ejemplos abre la primera puerta.
- Primer Hall con algunos limos, posibles jarrones y antorchas laterales. La idea anterior de recurso/mejoras del arco se deja fuera del alcance base por preferencia del autor por armas de valores fijos; no introducir economia ni niveles de enemigos. Dano inicial de 1 sigue como referencia tentativa. Funcion de los jarrones pendiente.
- **Primer Hall: ocho puertas confirmadas**, una de entrada, seis a habitaciones laterales y una salida condicionada hacia el minijefe limo. La sala vacia no es requisito de apertura.
- Segundo Hall mas pequeno con cuatro habitaciones: puzzle; puzzle de antorchas que lleva a la espada; dos rutas de sombras, cada una con cofre y media llave. Ambas mitades permiten abrir la cerradura final, bloqueada por una gran sombra. La espada consume su poder al superar ese bloqueo; los proyectiles oscuros o esbirros del jefe permiten recargarla.

Las conexiones y funciones expresamente descritas por el autor son la base vigente. Los detalles nuevos del asistente se indican como **[IDEA]**; no son canon. Los identificadores son de trabajo, no nombres del mundo.

## 2. Mapa de conexiones

```text
                    [Jefe final] -- [Salida]
                          |
               [Cerradura y bloqueo oscuro]
                          |
                 [Hall 2, mas pequeno]
                 /      /       \       \
             Puzzle  Antorchas  Sombras A  Sombras B
                        |          |          |
                     Espada     1/2 llave   1/2 llave
                          |
            (acceso al Hall 2 desde minijefe,
              no a traves de la sala Espada)

                   [Minijefe limo]
                          |
              [Puerta de salida del Hall 1]
                          |
 [Limo + palanca] ---- [HALL 1] ---- [Antorchas]
                          |
     [Sala vacia] ---- [HALL 1] ---- [Limos]
                          |
    [Mover cajas] ---- [HALL 1] ---- [Palanca]
                          |
                    [Llegada]
```

Las tres menciones a HALL 1 representan una unica sala alargada con tres puertas a cada lado. Sus otras dos puertas son llegada y salida al minijefe: total ocho. El minijefe conecta directamente con Hall 2; el esquema superior solo enumera sus cuatro ramificaciones. La cerradura del jefe esta en la segunda etapa, no en el primer Hall. No hay atajo de regreso al primer Hall confirmado. El esquema representa conexiones, no medidas definitivas.

### Apertura del primer Hall

**Marcadores de puerta:** cinco cuadrados que se iluminan al completar las cinco habitaciones con objetivo, uno por habitacion. La sexta, vacia/misteriosa, no tiene marcador. Es la direccion preferida expresada por el autor; no anadir piezas de llave al primer Hall por defecto. Distribucion grafica pendiente; no copiar el aspecto de Princess Quest.

Completar las cinco salas enciende sus cinco marcas. La sala de limos se completa derrotando a todos sus limos, no los de todo el mapa. La sala mixta exige superar el encuentro y activar su mecanismo. Las antorchas laterales del Hall se mantienen en el diseno, pero falta precisar si abrir la salida tambien exige encenderlas o si quedan como iluminacion/interaccion: no agregar una sexta marca ni un requisito invisible.

## 3. Funcion de cada habitacion

| Sala | Que hace el jugador | Que aprende o siente | Condicion de avance propuesta |
| --- | --- | --- | --- |
| Llegada | Prueba arco con dummy y ejemplos de cada mecanismo | Los mecanismos abren puertas | Resolver ejemplos abre acceso al Hall 1 |
| Hall 1 | Explora seis laterales, combate limos y enciende antorchas; jarrones por revisar | Centro de exploracion y progreso | Cinco marcas de las cinco salas; papel adicional de antorchas pendiente |
| Lateral: cajas | Coloca cajas sobre placas | Mantener mecanismos activados | Puzzle de cajas; detalle pendiente |
| Lateral: vacia | Explora una sala casi vacia, misteriosa, con pista en la pared | Ayuda visual opcional al puzzle de palancas posterior | Sin marca ni requisito; el puzzle se deduce tambien en su propia sala |
| Lateral: limo + palanca | Combina combate y mecanismo | Aplicar lo aprendido con una amenaza | Palanca y encuentro; orden pendiente |
| Lateral: antorchas | Resuelve un mecanismo de antorchas | Leer su estado | Regla exacta pendiente |
| Lateral: limos | Usa el arco en combate | Dominar arma base sin subir niveles | Derrotar todos los limos de esta sala enciende su marca; no exige limpiar Hall ni otras salas |
| Lateral: palanca | Acciona el mecanismo | Observar conexiones y cambios | Puzzle de palanca; detalle pendiente |
| Pasillo | Se enfrenta al minijefe limo | Cierre de la primera etapa | Vencerlo permite llegar al Hall 2 |
| Hall 2 | Conecta cuatro salas y puerta final | Nuevos objetivos y otra arma | Llave completa y poder suficiente para el bloqueo oscuro |
| Hall 2: puzzle | Posible adivinanza/patron de palancas | Interpretar una pista antes de accionar | Palancas falsas y funcion de salida aun pendientes |
| Hall 2: antorchas/espada | Resuelve puzzle y obtiene espada | Nueva capacidad, no sustitucion del arco | Acceso resoluble sin espada |
| Hall 2: sombras A | Atraviesa ruta y alcanza cofre | Usa espada y recupera brillo | Primera mitad de llave; completar una de las dos rutas deja media carga |
| Hall 2: sombras B | Atraviesa otra ruta y alcanza cofre | Segunda prueba; diferencias pendientes | Segunda mitad de llave; ambas rutas completadas dejan carga completa |
| Cerradura/bloqueo | Reune llave y emplea luz de espada | Dos requisitos distintos | Abrir entrada consume carga de espada |
| Jefe | Recarga mediante proyectiles oscuros o esbirros y combate con espada | Luz frente a oscuridad | Victoria; patrones y balance pendientes |

Meta orientativa del conjunto: 10-15 minutos, por comprobar jugando. La cantidad de salas, sus enemigos y sus dimensiones se pueden reducir antes de producir arte. No todas tienen que ser una pantalla exacta; perspectiva y camara quedan por revisar con un boceto jugable futuro.

## 4. Detalle: sala de llegada

### Composicion propuesta

```text
                 NORTE (orientacion de trabajo)
      +----------------------------------+
      | Muro roto      Luz cian          |
      |                                  |
      |     * punto de llegada           |
      |                                  +---+
      |          espacio de prueba           > al Hall 1
      |                                  +---+
      | Luz cian       escombros bajos    |
      +----------------------------------+
```

- Una abertura breve sobre el punto de llegada desaparece tras la caida. Su forma y animacion serian originales; no copiar aro, flores, dialogos ni secuencia de las referencias.
- ZorVaK se incorpora en una zona despejada, con su arco. No recibe dano por la introduccion.
- Muro morado oscuro, suelo menos saturado y luces cian laterales. El casco/visor no debe confundirse con una pista o proyectil por compartir color.
- La puerta al Hall 1 tiene contorno y suelo legibles; la luz orienta, pero la oscuridad no oculta la unica salida. Se abre al completar los ejemplos de mecanismos.
- Un breve aviso de movimiento/ataque puede desaparecer al usarlos. Texto exacto y controles definitivos pendientes; sin narracion extensa ni explicacion del portal.
- Incluye dummy para probar arco, una antorcha, una palanca y una caja/placa. Sus resultados comunican la apertura de la puerta. Distribucion y orden aun por dibujar; no colocar enemigos hostiles durante esta explicacion [IDEA]. Municion y recuperacion de flechas siguen por decidir.

### Comprobacion del boceto, antes de programar

1. Desde el punto de llegada se reconoce la salida, aunque no se lea texto.
2. Hay espacio para caminar en ocho direcciones y disparar sin colisionar inmediatamente con un muro.
3. La transicion futura no coloca al jugador dentro de un enemigo ni activa dano durante la incorporacion.
4. Repetir o saltar la introduccion no pierde el arco ni modifica la progresion.

## 5. Geometria, controles y progreso (revision del autor)

### Caminos y huecos

Las habitaciones, incluido el Hall, no necesitan un suelo rectangular enteramente transitable. El autor plantea caminos derivados, grietas y agujeros que conformen el recorrido. Pasos y puertas deben tener espacio claro; no volver imponente el Hall solo por hacerlo grande.

**Pendiente:** decidir si los agujeros bloquean movimiento o permiten caer. No asumir dano, muerte ni plataformeo. **[IDEA del asistente]** comenzar el diseno con bordes infranqueables; si despues se permiten caidas, devolver al ultimo suelo seguro y conservar salas completadas. Penalizacion y recuperacion pendientes de aprobacion.

### Caja y reinicio de habitaciones

- Llevar la caja de un origen a una placa por un recorrido mas elaborado que el ejemplo introductorio.
- El puzzle puede quedar mal colocado, pero no debe encerrar al jugador ni eliminar su posibilidad de salir y reiniciarlo.
- **Direccion confirmada:** si se sale y se vuelve a entrar sin completarlo, la habitacion recupera su estado inicial. Morir tampoco conserva el progreso parcial de una sala incompleta.
- Completar una habitacion conserva su resolucion y su marca. No exigir repetirla tras morir.
- **[IDEA]** conservar siempre una ruta de salida y no permitir que la caja bloquee el unico acceso de recuperacion. El reinicio de habitacion no debe depender de reiniciar todo el nivel.

### Controles arcade

Direccion solicitada: movimiento por WASD/flechas, equivalente a palanca arcade, mas dos acciones A/B. El autor considera Espacio para interaccion; aun no asigna funciones ni teclas definitivas. La propuesta anterior de Q para cambiar arma no se considera aprobada.

**[IDEA del asistente]** A usa el arma activa y B interactua con el objeto cercano. Falta resolver el cambio arco/espada sin agregar inadvertidamente un tercer boton. Evitar que una pulsacion ataque y active un objeto a la vez. Empujar con movimiento o mediante interaccion sigue pendiente.

### Autoguardado por complecion

El autor prefiere conservar objetivos completados automaticamente, sin puntos manuales de guardado. Salas incompletas se reinician al morir; las completas permanecen resueltas. No confundir esta direccion con el codigo actual, que recarga toda la escena y no guarda progreso.

**Aun por definir:** si el progreso tambien sobrevive al cerrar el juego, donde reaparece el personaje, salud recuperada, enemigos/jarrones que reaparecen y que cuenta exactamente como completar cada sala. Tampoco fijar aun que completar puzzle y recoger una recompensa separada sean el mismo evento.

### Espada, carga y reintentos

- Completar una de las dos rutas de sombras deja la espada a mitad de carga; completar ambas la deja llena. Como se distribuye la absorcion dentro de cada ruta sigue abierto.
- **[IDEA]** al morir, restaurar la carga correspondiente a las rutas completadas y sus recompensas ya obtenidas; no permitir duplicar carga repitiendo una sala ni exigir volver a matar sombras que ya no existen.
- La cerradura consume toda la carga al abrir el acceso final. **[IDEA]** registrar ese gasto junto con la apertura, sin restaurar una espada llena junto a una puerta ya abierta por un reintento mal definido.
- Dentro del jefe, proyectiles oscuros o esbirros permiten recargar. Oportunidades repetibles para que no haya un estado imposible; absorcion por barrido sigue como propuesta, no control confirmado.
- Siguen pendientes dano/umbral de brillo y consumo de carga durante el combate. No fijar numeros ni explicar el origen de la luz/oscuridad.

### Limos

Dos alternativas del autor: arrastrarse y atacar al acercarse, o avanzar a saltos. Ninguna elegida aun. **[IDEA del asistente]** empezar por saltos breves, con una contraccion visible antes de saltar y una pausa al aterrizar para que se pueda leer el ataque del primer enemigo. Los saltos no implican que atraviesen agujeros: esa regla requiere decision aparte.

### Pista y puzzle de palancas del segundo Hall

El autor propone adivinanza/patron con palancas falsas que reinicien el puzzle o no hagan nada; ambas variantes siguen abiertas. La pista se encuentra en la pared de la habitacion casi vacia del primer Hall; sustituye la idea anterior de una hoja.

**[CONFIRMADO por el autor]** Es una ayuda visual adicional para exploradores y quienes necesiten mas orientacion. La sala sigue siendo opcional: el puzzle tambien se puede deducir observando la sala de palancas. No exigir leer, visitar o activar la inscripcion para resolverlo. Simbolos y texto exactos pendientes; los de la maqueta son ilustrativos. Un error debe tener respuesta visible, sea reinicio o palanca sin efecto.

## 6. Ritmo e identidad

La primera etapa ofrece movimiento y amenazas faciles de leer; la segunda introduce silencio, luz y otra relacion entre armas y enemigos. Evitar que "segunda etapa" signifique simplemente mas oscuridad que impida ver.

Reconocer cada Hall al regresar de sus habitaciones debe producir la sensacion de haber comprendido un lugar. La segunda etapa agrupa la espada y dos rutas de llave; no obliga a volver a la primera para encontrar el sello. No es necesario explicar quien construyo los mecanismos para que sus conexiones fisicas sean comprensibles.

Sin nombre de espada, jefe, creador, faccion ni catastrofe. Limos y sombras necesitan siluetas y respuestas propias; aun no hay arte ni disenos aprobados para ellos. Las imagenes adjuntas orientan materiales, perspectiva, paleta y vestuario, no se incorporan como assets del juego.

## 7. Lo siguiente, aun en diseno

Dibujar llegada y puzzle de cajas con caminos transitables, huecos, origen/destino de la caja y salida de recuperacion. Quedan por cerrar caidas, funciones A/B, antorchas del Hall y comportamiento del limo; despues detallar pistas/palancas y reintentos del jefe. No programar ni hacer commits durante esta fase de debate.
