# Apartado 5 — Procesos y diagnóstico del sistema

## 5.1. Procesos, trabajos y señales

Ejecuta el laboratorio seguro:

```bash
bash 1_experimentar_procesos_y_senales.sh
```

El script inicia solo `sleep 300`, captura su PID con `$!`, lo muestra mediante `jobs -l` y `ps`, y envía `SIGTERM` a ese PID. `wait` comprueba la terminación; Bash devuelve normalmente `143` cuando el hijo termina por `SIGTERM` (128 + 15). Si el script sale antes, su limpieza solicita `SIGTERM` al mismo proceso que lanzó. No requiere `sudo`.

Para practicar el control interactivo de trabajos en la misma terminal, escribe:

```bash
sleep 300
```

Pulsa `Ctrl+Z`, consulta `jobs -l`, reanuda con `bg %1` y vuelve a primer plano con `fg %1`. Una vez esté en primer plano, `Ctrl+C` envía normalmente `SIGINT` al grupo foreground y termina el `sleep`. Estos pasos no se ejecutan dentro del script porque `fg` y `bg` controlan trabajos de una shell interactiva.

### Guion breve para el vídeo del apartado 5

1. Ejecuta `sleep 300`, pulsa `Ctrl+Z` y compara el número de trabajo de `jobs -l` con su PID.
2. Usa `bg %1` y luego `fg %1`; muestra que cambia de plano y no se crea un proceso nuevo.
3. Pulsa `Ctrl+C` para terminar el proceso de prueba en primer plano y explica `SIGINT`.
4. Ejecuta el script para ver `$!`, `ps`, `SIGTERM` y el estado de `wait` con un proceso aislado.
5. Cierra aclarando que `SIGKILL` no permite limpieza normal y se reserva para el último recurso.

**Criterio de comprobación:** deben verse el job y el PID como identificadores diferentes, la suspensión/reanudación y la terminación del proceso de prueba sin enviar señales a otros procesos.

## 5.2. Recursos y dispositivos

Ejecuta la observación desde esta carpeta o indica otra ruta existente:

```bash
bash 2_inspeccionar_recursos_y_dispositivos.sh
bash 2_inspeccionar_recursos_y_dispositivos.sh /var/log
```

El script no escribe archivos ni cambia el sistema. Reúne una instantánea de procesos, una muestra de `top`, memoria, espacio y tipo del sistema de archivos, tamaño atribuido a la ruta, dispositivos de bloques y el montaje que contiene la ruta elegida.

### Cómo leer el resultado

- `ps` muestra una instantánea; su columna `%CPU` no equivale a una medición instantánea del intervalo actual. `top` ayuda a observar cambios en pantalla; el script pide una sola muestra para que la salida sea acotada.
- `free -h` resume memoria y swap. Interpreta `available` junto con las cachés, en vez de tratar toda memoria no libre como un problema.
- `df -hT RUTA` muestra uso del sistema de archivos que contiene la ruta. `du -sh RUTA` recorre esa ruta y estima el espacio atribuido a sus contenidos; puede tardar y no incluye lo que no pueda leer.
- `lsblk` muestra dispositivos de bloques y relaciones visibles. `findmnt -T RUTA` identifica el montaje que contiene la ruta.

`df` y `du` pueden informar cifras diferentes: responden preguntas distintas y pueden influir metadatos, permisos, montajes anidados y archivos borrados que aún estén abiertos por procesos.

### Comprobación

1. Ejecuta el script con la ruta actual y observa las secciones de CPU y memoria.
2. Compara `df` con `du` para esa ruta: uno resume el sistema de archivos y el otro recorre sus contenidos.
3. Usa `lsblk` y `findmnt` para relacionar el dispositivo, el sistema de archivos y el montaje.
4. Prueba una ruta inexistente: debe informar del error y terminar con estado 2.

**Criterio de comprobación:** explicar qué entidad mide cada salida y evitar atribuir el síntoma a una sola cifra.

## 5.3. Diagnóstico basado en evidencia

Ejecuta el caso reproducible:

```bash
bash 3_diagnosticar_fallo_controlado.sh
```

El script crea un directorio temporal propio, comprueba un archivo de configuración ausente y registra la hora, fase, código de salida y mensaje. Después añade la configuración esperada y repite la misma comprobación. La trampa de salida elimina el directorio temporal incluso si la práctica se interrumpe.

Este caso no inicia un servicio real ni escribe en el journal del sistema. Sirve para ensayar el recorrido de diagnóstico; `journalctl` se consulta por separado y solo aporta entradas que existan y sean accesibles para el usuario.

### Ficha para registrar una investigación

| Campo | Anotación |
|---|---|
| Síntoma y paso que lo reproduce | ¿Qué falla y qué comando o acción lo provoca? |
| Hora, usuario y contexto | ¿Cuándo ocurre, con qué identidad y en qué entorno? |
| Evidencia | Mensaje, código de salida, estado, recurso o registro pertinente. |
| Hipótesis | ¿Qué condición explicaría esa evidencia? |
| Prueba controlada | ¿Qué única condición se cambia o comprueba? |
| Resultado y siguiente paso | ¿Se confirmó? ¿Qué evidencia se conserva o qué hipótesis se revisa? |

**Criterio de comprobación:** el primer control debe registrar estado 2 por configuración ausente; después de corregirla, la misma comprobación debe registrar estado 0. La práctica no debe dejar archivos temporales ni alterar servicios reales.
