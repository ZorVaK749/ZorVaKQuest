# ZorVaKQuest - diseno publico

Resumen publicable del diseno y estado del proyecto. El GDD completo y la Biblia se conservan localmente porque contienen antecedentes privados; no forman parte de este respaldo publico. Este documento no reproduce esa biografia ni la sustituye.

## Vision

Aventura RPG 2D de exploracion, combate y puzzles, con vista superior. Protagonista: ZorVaK, un Ranger viajero dimensional. Referencia principal de lenguaje jugable: Princess Quest de FNaF: Security Breach; mapas, personajes, recursos y ambientacion jugable deben ser propios.

Tono de aventura, humor y emocion, con momentos oscuros. Mundo comprensible sin conocer la historia anterior del personaje. No estan fijados nombre del mundo, culturas, catastrofe, antagonistas globales ni final.

## Nivel 1 aprobado

- Llegada a una mazmorra morada con luces azul/cian. Solo arco al comenzar.
- Tutorial con dummy, antorcha, palanca y caja/placa que abren la primera puerta.
- Primer Hall con ocho puertas: entrada, seis salas laterales y salida al minijefe limo.
- Cinco objetivos y cinco cuadrados que se iluminan en la puerta. Salas: cajas, palancas, antorchas, limos y combate/palanca. Sexta sala misteriosa sin requisito de apertura.
- Inscripcion opcional en la pared de la sala misteriosa: ayuda visual, nunca unica pista necesaria.
- Segundo Hall menor con cuatro salas: puzzle de palancas, antorchas/espada, dos rutas de sombras con media llave en cada cofre.
- Arco eficaz contra limos, ineficaz contra sombras. Espada luminosa eficaz contra sombras, con dano muy bajo contra limos.
- Cada ruta de sombras completada aporta media carga de espada. Ambas mitades de llave y luz acumulada permiten superar el acceso final, consumiendo la carga.
- Jefe final vulnerable a la espada; sus proyectiles oscuros o esbirros ofrecen recarga. Luz contra oscuridad: origen y explicacion deliberadamente abiertos.

## Estado jugable real

La beta local implementa solo la primera etapa: tutorial, arco, Hall de ocho puertas, seis salas, cinco marcas, minijefe y llegada al Hall II. La segunda etapa, espada, sombras, llaves y jefe final son diseno futuro, no sistemas implementados.

Salas incompletas se reinician al reentrar o morir; las completas conservan progreso durante esa partida. No hay guardado en disco. Huecos infranqueables, limos a saltos y controles de dos acciones son supuestos reversibles de prototipo. Sin economia ni mejoras de armas.

Se conserva el prototipo anterior `mundo.tscn`. La beta arranca desde `beta/nivel_1.tscn` y extiende movimiento/salud del jugador y salud/senal de derrota del enemigo originales. El impulso de ataque es solo visual y no desplaza cuerpo, colision ni origen del arma.

La correccion de flechas sincroniza la zona vulnerable del limo con el dibujo del salto y detecta origen interior; mantiene colision con paredes y un impacto por flecha. No cambia la frecuencia fisica del proyecto.

## Documentos de trabajo publicables

- [Plano completo objetivo](Nivel_1.md).
- [Boceto visual HTML](bocetos/Nivel_1_beta.html).
- [Informe tecnico de la beta y correccion de impactos](Beta_0.2.md).
- [Backlog](Backlog.md).
- [Guia de preparacion de Beta 0.5](Publicar_Beta_0.5.md).

La denominacion interna sigue siendo beta 0.2. Beta 0.5 es la publicacion propuesta: licencia, exportacion y release aun pendientes. No se elige licencia ni se declara arte final por guardar este avance en GitHub.
