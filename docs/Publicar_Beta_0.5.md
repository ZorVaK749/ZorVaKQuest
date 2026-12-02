# Publicar ZorVaKQuest - Beta 0.5

Guia de preparacion y aprendizaje, 2026-10-20. No aplica una licencia, no cambia la version, no exporta, no crea commits/tags ni publica una release por si sola. El autor debe confirmar las condiciones de distribucion antes de aplicarlas.

## 1. Que vamos a publicar

Nombre humano propuesto: **ZorVaKQuest - Beta 0.5**.
Etiqueta Git propuesta: **v0.5.0-beta.1**. Es una prerelease, no una version final ni una afirmacion de que el juego este terminado al 50 %.
Plataforma del primer paquete: **Windows x86_64**.

Contenido jugable actual: primera etapa de mazmorra con arco, llegada/tutorial, Hall con ocho puertas, seis salas, cinco marcas, minijefe y llegada al Hall II. Sin espada/sombras/jefe final implementados, sin guardado al cerrar. Arte y controles provisionales. Debe decirse en las notas de la release.

La version interna y el HUD aun dicen beta 0.2; hay que actualizarlos juntos, sin alterar los documentos historicos de aquella entrega. `project.godot` aun no declara `config/version`.

## 2. Copyright, licencia y anticopia

- **Copyright/derecho de autor:** en general protege automaticamente las aportaciones originales que cumplan los requisitos de la ley aplicable. No necesita un archivo llamado "anticopyright" para existir. Registro formal y sus beneficios dependen del pais.
- **Licencia:** comunica que permisos das a quien recibe el juego o codigo. Puede permitir jugar sin permitir reutilizar arte/codigo ni redistribuir el paquete.
- **Anticopia/DRM:** una medida tecnica diferente. Ni una licencia ni un PCK integrado impiden que alguien copie o extraiga el programa. No prometer proteccion absoluta.
- **Anticopyright** suele expresar rechazo a las restricciones del copyright: no es el termino para reservar derechos.

Opciones que el autor debe elegir:

| Opcion | Consecuencias |
| --- | --- |
| Propietaria / derechos reservados con permiso para jugar | Recomendacion si se quiere distribuir la beta sin autorizar reutilizacion de codigo, personajes o assets. Redactar permisos/restricciones y excepciones legales con claridad. No es open source. |
| Codigo con MIT, arte/lore reservados por separado | Permite copiar, modificar, redistribuir y vender el codigo bajo sus condiciones; requiere delimitar claramente que no cubre MIT. No elegir si el objetivo es impedir su reutilizacion. |
| Proyecto abierto con otra licencia | Elegir conscientemente sus obligaciones; no se agrega una licencia popular solo para que GitHub muestre una insignia. |

Un posible aviso de atribucion, sujeto a confirmar titular y alcance, seria `Copyright (c) 2026 ZorVaK749. Todos los derechos reservados.` No basta por si solo para explicar las condiciones de uso de una beta descargable. No reclamar como propios Godot, dependencias, disenos ajenos ni materiales sobre los que no se tengan derechos. Contenido generado con ayuda de IA puede tener limites de proteccion segun jurisdiccion; no garantizar exclusividad.

No se recomienda empezar por DRM ni cifrado avanzado. Una firma digital de Windows identifica al editor/integridad, pero tampoco es una proteccion anticopia.

Esta guia es orientacion tecnica/general, no asesoramiento juridico. Para condiciones comerciales, registro de marca o conflictos de derechos, consultar un profesional de la jurisdiccion correspondiente.

## 3. Repositorio publico frente a juego descargable

Son publicaciones diferentes:

- Un repositorio publico permite ver el codigo y, bajo los terminos de GitHub, hacer forks en la plataforma. Derechos reservados no elimina esas posibilidades. Tampoco desaparecen las copias anteriores al hacerlo privado.
- Una release agrupa una etiqueta Git, notas y archivos descargables. El publico descarga el ZIP de Windows, no necesita instalar Godot.
- Si no se quiere exponer el codigo, se puede mantener el desarrollo privado y usar un repositorio publico de distribucion que solo tenga documentacion/avisos y releases. Esto requiere decidirlo antes de cambiar visibilidad o publicar.
- Si se mantiene publico este repositorio, GitHub tambien ofrece archivos automaticos "Source code" del tag: **todo lo rastreado en ese commit puede descargarse**, incluidos documentos.

No hay licencia actualmente en la raiz. No se ha hecho una auditoria completa de contenido ya publicado en el historial remoto. Agregar una licencia no revoca permisos previamente concedidos ni borra el historial.

## 4. Privacidad y autoria antes del commit

- Biblia local `ZorVaK_Biblia_Lore_v0.1.md`: contiene antecedentes expresamente privados. No subirla ni empaquetarla por defecto. Actualmente no esta rastreada en Git.
- Revisar GDD, prompts y documentos de trabajo: pueden repetir antecedentes privados, rutas del equipo, datos personales o referencias que no son contenido publicable. No basta con excluir solo la Biblia.
- El `.gitignore` evita futuras adiciones accidentales, pero no borra archivos ya rastreados, versiones anteriores ni contenido del PCK. Revisar tambien los filtros de exportacion.
- No usar `git add .`/`git add -A` antes de una revision de privacidad. Elegir los archivos de la entrega y revisar el diff preparado.
- No incluir `.git`, `.godot`, credenciales, `.env`, certificados, claves de firma ni capturas temporales en el paquete.
- No importar retratos, sprites, musica, texturas, nombres o disenos de franquicias como si fueran propios. Inspirarse en una mecanica no da derechos sobre sus assets.
- Revisar cada recurso externo con fuente y licencia, incluidos fuentes e iconos. El personaje beta es un placeholder, no la aprobacion definitiva de publicacion de cualquier diseno del casco.
- `SECURITY.md` actual es una plantilla con versiones 5.1/5.0/4.0 ajenas al proyecto: completar con datos reales o indicar honestamente el canal de reportes, sin inventar soporte. No es un archivo de licencia.

La eliminacion local de `PROMPT_OPENCODE.md` ya estaba presente durante esta revision. No se restaura ni se convierte automaticamente en una eliminacion publicada; revisar esa decision antes de preparar el commit.

## 5. Licencias de Godot y dependencias

Godot permite juegos propietarios/comerciales; no obliga a publicar el codigo del juego ni cobra regalias por usar el motor.

Distribuir con el paquete:

- `LICENSE.txt`: las condiciones elegidas para ZorVaKQuest, sin apropiarse de los componentes de terceros.
- `THIRD_PARTY_NOTICES.txt`: atribucion y texto de licencia de Godot y dependencias aplicables, fuentes y otros recursos. No basta con decir "hecho en Godot".
- `README_JUGAR.txt`: instrucciones para jugadores, controles, version, limitaciones y reportes.

Para evitar textos desactualizados, obtener las licencias del motor instalado mediante `Engine.get_license_text()`, `Engine.get_license_info()` y `Engine.get_copyright_info()`, o el archivo oficial de copyrights de la version exacta. Revisar que cualquier recurso del juego no cubierto por esos datos tenga su atribucion independiente.

## 6. Instalar plantillas de exportacion

Motor comprobado: **Godot 4.7.2 stable**. La carpeta estandar de plantillas existe, pero no contiene plantillas; tampoco hay `export_presets.cfg` todavia.

En Godot:

1. **Editor -> Administrar plantillas de exportacion** (la etiqueta puede variar con la traduccion).
2. Descargar e instalar las plantillas de **la misma version exacta: 4.7.2 stable**.
3. Si la descarga integrada falla, obtener el archivo oficial `.tpz` de esa version e instalarlo desde ese dialogo. No usar una descarga de terceros ni mezclar versiones.

La plantilla es el motor optimizado que se entrega con los datos del juego; no se envia el editor completo.

## 7. Crear el preset Windows

En **Proyecto -> Exportar -> Anadir -> Windows Desktop**:

1. Nombre: `Windows Desktop`.
2. Arquitectura: `x86_64`.
3. Carpeta de salida: `exports/beta-0.5/windows/` (ya esta ignorada por Git).
4. Ejecutable: `ZorVaKQuest.exe`.
5. Exportar en modo release: desmarcar **Export With Debug / Exportar con depuracion** al exportar.
6. Preferir PCK separado para esta primera distribucion. Se entregan EXE y PCK juntos. Integrarlo en EXE es opcional, no anticopia, y no es necesario para esta beta.
7. Recursos: preferir **escenas seleccionadas y sus dependencias**, seleccionando `beta/nivel_1.tscn`. Revisar dependencias de scripts/preloads y comprobar el resultado en ejecucion. No exportar tests, documentos privados ni el repositorio completo con comodines.
8. En filtros, excluir Biblia, `docs/`, `tests/`, prompts y otros archivos de trabajo que no sean necesarios para jugar. No agregar `*.md` globalmente como recursos de exportacion.
9. Version del proyecto: `0.5.0-beta.1`. Si las propiedades de version de Windows requieren cuatro componentes numericos, usar `0.5.0.0` para file/product version; el titulo publico puede seguir siendo Beta 0.5.
10. Icono propio pendiente: no prometer que el placeholder de Godot sea la imagen final. No usar disenos ajenos sin derechos.

No cambiar el renderer para publicar sin necesidad. Actualmente se usa Mobile/Vulkan; esto limita equipos muy antiguos o sin soporte adecuado. Probar primero y documentar compatibilidad real, no requisitos minimos inventados.

El preset se puede guardar en Git tras revisar que no contenga secretos. `export_credentials.cfg`, certificados y contrasenas no se suben.

Una vez instalado y creado el preset, el comando equivalente sera (no funciona aun sin esos pasos):

```powershell
& 'C:\Users\ZorVa\Downloads\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64.exe' --headless --path . --export-release "Windows Desktop" "exports/beta-0.5/windows/ZorVaKQuest.exe"
```

Crear la carpeta de salida antes de ejecutarlo. Si Godot genera otros archivos necesarios junto al EXE, conservarlos; no repartir solo el EXE si depende de un PCK o DLL.

## 8. Probar el ejecutable y empaquetar

Antes de publicar:

- Volver a ejecutar importacion y las cuatro suites: `smoke.gd`, `progression.gd`, `beta.gd`, `arrow_hits.gd`. Ultimo estado comprobado: 137 comprobaciones unicas pasan; repetir sobre el estado final que se etiquetara.
- Abrir el **EXE exportado**, no conformarse con F5. Probar tutorial, cinco marcas, transiciones, minijefe, muerte/reintento, cierre y reapertura.
- Probar desde una carpeta distinta al repositorio y, si es posible, otro PC que no tenga Godot instalado.
- Revisar el paquete/PCK y los archivos preparados para Git para confirmar ausencia de datos privados. Una exportacion exitosa no prueba esto por si sola.
- Probar controles, resolucion, legibilidad y sonido (actualmente no hay audio final). Las pruebas automatizadas no sustituyen una partida humana.
- Advertir: no guarda progreso al cerrar; el corte termina al llegar al segundo Hall.

Estructura orientativa del ZIP:

```text
ZorVaKQuest-Beta-0.5-Windows-x64/
  ZorVaKQuest.exe
  ZorVaKQuest.pck
  LICENSE.txt
  THIRD_PARTY_NOTICES.txt
  README_JUGAR.txt
  [otros archivos que requiera la exportacion]
```

Comprimir **la carpeta del juego**, no el proyecto. Nombre: `ZorVaKQuest-Beta-0.5-Windows-x64.zip`.

Crear un hash SHA-256 para que quien descargue pueda verificar integridad:

```powershell
Get-FileHash -Algorithm SHA256 'exports/beta-0.5/ZorVaKQuest-Beta-0.5-Windows-x64.zip'
```

El hash no certifica autoria ni reemplaza antivirus o firma. Publicarlo junto con la release.

Un programa pequeno y sin firma puede mostrar avisos de SmartScreen/antivirus. No pedir que desactiven protecciones: verificar procedencia/hash, revisar falsos positivos y considerar firma digital cuando compense. No se dispone de certificado de firma confirmado para esta entrega.

## 9. Commit, etiqueta y release: orden correcto

1. Elegir licencia, titular y modelo de publicacion; limpiar solo lo autorizado para la entrega publica.
2. Unificar version y preparar preset/avisos.
3. Revisar `git status`, `git diff` y, despues de seleccionar archivos, `git diff --cached --stat` y `git diff --cached`. No publicar documentos privados.
4. Hacer commit del estado final. Los binarios se adjuntan a la release, no a la rama de codigo.
5. Exportar y probar exactamente ese estado, sin cambios pendientes de codigo o recursos de juego. Si se corrige algo, hacer nuevo commit y volver a exportar/probar antes de etiquetar.
6. Subir el commit a `main` sin forzar. Si GitHub tiene cambios nuevos, revisarlos antes de integrar; no reescribir historial por conveniencia.
7. Crear/subir el tag que identifica **ese mismo commit**.
8. Crear la release en borrador, adjuntar ZIP/hash y revisar, despues publicar como prerelease.

Comandos orientativos, solo cuando lo anterior este confirmado y el tag no exista:

```powershell
git tag -a v0.5.0-beta.1 -m "ZorVaKQuest Beta 0.5"
git push origin main
git push origin v0.5.0-beta.1
```

No ejecutar automaticamente desde esta guia. No mover una etiqueta ya publicada para reemplazar una beta: crear `v0.5.0-beta.2` y un nuevo paquete si se corrige el ejecutable.

## 10. Crear la release desde GitHub (sin instalar CLI)

En `https://github.com/ZorVaK749/ZorVaKQuest`:

1. Abrir **Releases -> Draft a new release** (o `https://github.com/ZorVaK749/ZorVaKQuest/releases/new`).
2. Elegir tag `v0.5.0-beta.1`, ya asociado al commit probado. Si se crea desde la web, verificar el Target; no etiquetar una version antigua por error.
3. Titulo: `ZorVaKQuest - Beta 0.5`.
4. Notas: contenido jugable, controles, Windows x64, limitaciones, licencia y forma de reportar errores. No decir "nivel completo" ni "guardado automatico persistente".
5. Adjuntar `ZorVaKQuest-Beta-0.5-Windows-x64.zip` y hash SHA-256.
6. Marcar **This is a pre-release**. Guardar primero como borrador para revisar todos los archivos.
7. Publicar cuando se confirme. Verificar descarga del ZIP desde GitHub y que abre correctamente.

GitHub CLI no esta instalado actualmente. Se puede usar la web; no hace falta instalarlo para publicar una release.

## 11. Pendientes que requieren decision del autor

- Licencia propietaria o abierta, titular del aviso y permisos de videos/streams, redistribucion y mods. No se eligen automaticamente.
- Codigo de desarrollo publico o privado; si se usa un repositorio separado de distribucion.
- Documentos de trabajo que se pueden publicar y cuales quedan privados.
- Descargar plantillas 4.7.2 e instalar preset. Antes de hacerlo, no afirmar que existe un ejecutable listo.
- Aprobar ZIP probado y notas antes de commit/tag/publicacion.

## Fuentes oficiales consultadas

- Godot, obligaciones de licencia: https://docs.godotengine.org/en/stable/about/complying_with_licenses.html
- Godot, exportar Windows: https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_windows.html
- GitHub, licenciar repositorios y limites de repositorios publicos: https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository
- GitHub, crear releases: https://docs.github.com/en/repositories/releasing-projects-on-github/managing-releases-in-a-repository
