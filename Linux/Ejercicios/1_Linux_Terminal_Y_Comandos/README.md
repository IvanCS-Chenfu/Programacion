# Apartado 1 — Linux, terminal y comandos

## 1.1. Identificar el entorno

El script `1_identificar_entorno.sh` muestra el nombre de la distribución, la versión del kernel y la versión de Bash que está ejecutando el propio script. Es de solo lectura y no necesita privilegios administrativos.

### Requisitos

- Bash.
- `/etc/os-release`, usado para identificar la distribución.
- `uname`, disponible en Ubuntu para consultar el kernel.

### Ejecución

Desde esta carpeta:

```bash
bash 1_identificar_entorno.sh
```

En Ubuntu 24.04 se espera una salida con `Ubuntu 24.04...`, `Linux` y una versión de Bash. Los valores del kernel y de Bash dependen del sistema donde se ejecute.

El resultado identifica el intérprete de este script, que es Bash porque se invoca con `bash`. No demuestra qué shell interactiva abrió la terminal ni identifica la aplicación de terminal gráfica. El diagrama de la wiki explica esas piezas y su relación.

## 1.2. Consultar comandos y ayuda

`2_consultar_comandos_y_ayuda.sh` compara un builtin de Bash (`cd`) con un programa externo (`ls`). No modifica archivos.

### Ejecución

```bash
bash 2_consultar_comandos_y_ayuda.sh
```

### Qué observar

- `type -a cd` identifica `cd` como builtin; `help cd` muestra la ayuda que Bash incorpora para ese comando.
- `type -a ls` muestra cómo se resuelve `ls` dentro del script. La ruta concreta puede variar según la instalación.
- `help ls` termina con estado distinto de cero porque Bash no tiene ayuda integrada para ese programa. El script captura ese resultado y continúa.
- `ls --help` presenta la ayuda que proporciona `ls`; su contenido y formato dependen de la implementación instalada. La lista es extensa: busca primero la forma general de uso y luego las opciones que te interesen.
- `printf '<%s>\n' 'archivo con espacios'` muestra el argumento entre delimitadores. Las comillas hacen que Bash lo entregue como una sola palabra.

### Resultado esperado y comprobación

En Ubuntu, `type -a cd` debe identificar un builtin y `type -a ls` debe mostrar una ruta ejecutable, que puede variar. `help ls` imprime un diagnóstico en el error estándar; es el caso esperado y el script sigue hasta completar la demostración. La última línea debe ser `<archivo con espacios>`.

Puedes comprobar por separado el tipo que Bash asigna a cada nombre:

```bash
type -t cd
type -t ls
```

En la configuración habitual de Ubuntu, la primera orden responde `builtin` y la segunda `file`.

Para comprobar aliases de la propia sesión, ejecuta `type -a ls` directamente en una terminal interactiva. El script se ejecuta en una sesión Bash no interactiva y puede no cargar los aliases personales.

## 1.3. Historial y completado en una sesión temporal

`3_practicar_historial_y_completado.sh` crea tres archivos de ejemplo en una carpeta temporal y abre una sesión Bash interactiva sin cargar la configuración personal. Activa una opción de Readline para mostrar las coincidencias ambiguas de forma consistente. La sesión usa un archivo de historial temporal; al escribir `exit` o cerrar la sesión, el script elimina la carpeta de práctica.

### Ejecución

```bash
bash 3_practicar_historial_y_completado.sh
```

Necesitas Bash y una terminal interactiva. En Ubuntu, `mktemp`, `env` y `rm` están disponibles para preparar y retirar el entorno temporal; no se requieren privilegios administrativos.

### Secuencia de práctica

1. Ejecuta `pwd` y `ls` para reconocer dónde estás y qué archivos hay.
2. Escribe `ls rep` y pulsa Tab. Bash extiende el prefijo común y muestra las coincidencias `reporte_borrador.txt` y `reporte_final.txt`; el prefijo todavía no basta para elegir una. Pulsa Ctrl+A y luego Ctrl+K para vaciar esa línea incompleta.
3. Escribe `cat reporte_f`, pulsa Tab y luego Intro. Debe completarse `reporte_final.txt` y mostrarse `Informe final de práctica.`
4. Escribe `history` y usa ↑ para recuperar una orden. Inspecciónala antes de Intro. Como error seguro, prueba `cat archivo_inexistente.txt` y observa el diagnóstico sin que cambie ningún archivo.
5. Ejecuta `cd /tmp` y después `pwd`. Usa ↑ hasta recuperar `cat reporte_final.txt`; la orden es relativa al directorio anterior. No la ejecutes: vacíala con Ctrl+A y Ctrl+K.
6. Escribe `exit` para cerrar la sesión y dejar que el script retire el laboratorio temporal.

En una sesión corriente, el momento en que aparecen las alternativas depende de la configuración de Readline; el laboratorio fija una opción para que se vean en la primera Tab. El historial es de esa sesión temporal, no el historial personal. Ninguna orden de la secuencia necesita `sudo`.

## Vídeo integrado del apartado 1

El [guion del vídeo](guion_video_apartado_1.md) integra la consulta de ayuda de 1.2 con el autocompletado, el historial y la revisión segura de 1.3. La grabación queda pendiente.
