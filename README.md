# antiCode

<p align="center">
  <img src="logo.png" alt="antiCode" width="420">
</p>

antiCode es un agente de programación escrito en Python para la terminal de Android mediante Termux. La versión incluida es la 4.0.1 y usa principalmente la biblioteca estándar de Python. Su propósito es reunir en una misma conversación el pedido del usuario, la inspección del proyecto, la creación de un plan, la ejecución de herramientas y la comprobación del trabajo. Así reduce el cambio entre chat, editor, terminal y gestor de archivos en tareas pequeñas o medianas. Está pensado para trabajar desde un teléfono o una tableta y guardar el proyecto en una carpeta accesible desde el almacenamiento del dispositivo.

Para empezar se instala con `install.sh` y se abre con `anticode` o `antiCode`. Termux proporciona el entorno de terminal. Al iniciar, antiCode puede pedir el nombre de una carpeta de trabajo y guardarla dentro de Descargas/antiCode si existe permiso de almacenamiento. `/add-dir` añade una carpeta permitida, `/cd` entra en ella y `/carpeta` cambia el destino de los archivos. Una línea que empieza con `!` se ejecuta directamente en la shell, mientras que los pedidos normales pasan al modelo.

El agente distingue saludos y preguntas simples de tareas que requieren trabajo. En una tarea compleja debe publicar primero un plan de dos a ocho pasos. Luego sigue los pasos en orden, ejecuta una parte por turno y marca cada paso como terminado con `paso_listo`. Las herramientas disponibles pueden listar y leer archivos, crear o reemplazar contenido, editar una coincidencia exacta, ejecutar comandos, cargar skills y delegar una revisión a un subagente de solo lectura. Después de una prueba fallida puede analizar el resultado y corregirlo.

Los proveedores incluidos son SEA-LION, Kilo Gateway, OVHcloud y AI Horde. Kilo, OVHcloud y AI Horde pueden responder sin clave; el proyecto fija tasas aproximadas de 200 solicitudes por hora para Kilo, dos por minuto por modelo para OVHcloud y respuestas cortas para AI Horde. SEA-LION necesita una clave guardada con `/key` o en `SEALION_API_KEY`; la aplicación limita sus solicitudes a diez por minuto. `/model` permite seleccionar `auto`, un modelo específico o el modo automático de un proveedor. `auto` clasifica la tarea y prueba modelos sin clave como respaldo. Los primeros 400 caracteres pueden enviarse a clasificadores externos; si no responden, antiCode usa palabras clave locales.

Las skills son archivos Markdown bajo `~/.anticode/skills/NOMBRE/SKILL.md`. El paquete incluye instrucciones para depurar, trabajar en proyectos grandes, escribir Python, refactorizar, crear pruebas, revisar seguridad, usar Git, SQLite, APIs REST, interfaces móviles y HTML. El subagente solo puede leer archivos, listar carpetas y cargar una skill. Los servidores MCP se leen de `~/.anticode/mcp.json` y se conectan por stdio. El ejemplo incluido devuelve fecha, hora y espacio libre.

Las sesiones se guardan como JSON en `~/.anticode/sesiones`; `/sesiones` las muestra, `/nueva` crea una nueva y `/compactar` genera un resumen para liberar contexto. La aplicación calcula un límite aproximado de 500 000 caracteres. Hay niveles bajo, medio, alto, máximo y supercode, que cambian si se activa el razonamiento y cuántos tokens se solicitan. Los modos preguntar, auto y plan controlan las confirmaciones: preguntar pide aprobación para cambios y comandos según corresponda, plan impide comandos y escritura, y auto permite el flujo continuo.

Las cuotas y la velocidad dependen de proveedores externos. El texto necesario del pedido se envía al proveedor seleccionado y los clasificadores reciben una muestra limitada. El proyecto advierte no enviar claves ni datos privados a estos terceros. La clave local se puede guardar con permisos 600. antiCode puede guardar historial, rutas abiertas y una lista de artefactos en `~/.anticode`; los servidores MCP pueden ejecutar procesos locales, así que su configuración debe revisarse. Los comandos peligrosos comunes activan confirmación, pero el agente no reemplaza permisos, pruebas ni revisión humana: los cambios deben comprobarse antes de usarlos en datos o sistemas importantes.

## Ejemplos de pedidos

- “Crea una página móvil en HTML y CSS para una lista de tareas.”
- “Depura este error de Python y explica la causa antes de cambiar el código.”
- “Revisa las rutas y permisos de mi proyecto, después haz solo correcciones pequeñas.”
- “Escribe pruebas para el archivo `parser.py` y ejecútalas.”
- “Instala un servidor local solo si hace falta y dime qué puerto usa.”
- “Refactoriza esta función sin cambiar su API pública.”
- “Crea un script que consulte una API REST y guarde el resultado en SQLite.”
- “Usa un subagente para revisar las consecuencias de seguridad de estos cambios.”

## Instalación

Los requisitos preparados en el proyecto son Python y, en Termux, `termux-setup-storage`. El instalador añade el comando `anticode`, crea los directorios `~/.anticode` y copia las skills y el servidor MCP de ejemplo.

```bash
pkg update -y
pkg install -y python unzip
termux-setup-storage
unzip -o anticode.zip
cd anticode
bash install.sh
anticode
```

Si la versión anterior utilizaba el directorio `.bro`, el instalador intenta migrar la configuración a `.anticode` y elimina claves antiguas de proveedores que ya no se usan. Ejecuta `/help` dentro de la aplicación para ver todos los comandos disponibles.

## Comandos útiles

| Comando | Función |
|---|---|
| `/key` | Guardar la clave SEA-LION |
| `/model` | Elegir proveedor o modelo |
| `/level` | Cambiar el nivel de razonamiento |
| `/mode` | Cambiar entre preguntar, auto y plan |
| `/plan` | Mostrar el plan actual |
| `/skills` | Ver las skills disponibles |
| `/mcp reload` | Recargar servidores MCP |
| `/sesiones` | Abrir una sesión guardada |
| `/compactar` | Resumir el contexto |
| `/artifact` | Ver archivos creados por el agente |
| `/exit` | Salir |
