# Guion — Vídeo integrado del apartado 2

## Propósito

Conectar las rutas de 2.1 y las operaciones de 2.2 con la expansión de nombres, los enlaces y los metadatos de 2.3. Mostrar cómo comprobar los efectos dentro de laboratorios temporales.

**Duración orientativa:** 5–6 minutos.

## Preparación

- Usa Ubuntu 24.04 o un entorno compatible con Bash y GNU Coreutils; `less` solo hace falta para la demostración opcional del paginador.
- Abre una terminal en `repo/Linux/Ejercicios/2_Sistema_De_Archivos_Y_Operaciones_Con_Archivos`.
- Ten disponibles `1_rutas_absolutas_y_relativas.sh`, `2_operaciones_en_laboratorio.sh` y `3_patrones_enlaces_y_metadatos.sh`.
- No uses archivos personales ni ejecutes la práctica con `sudo`.

## Secuencia de grabación

### 1. Partir de una ruta conocida — 2.1

1. Ejecuta `bash 1_rutas_absolutas_y_relativas.sh`.
2. Señala la ruta absoluta que aparece bajo `/tmp` y las rutas relativas que llegan al mismo `notas.txt` desde el laboratorio y desde `proyecto`.
3. Observa que el prefijo temporal cambia en cada ejecución y que el laboratorio se elimina al terminar.

### 2. Comprobar operaciones — 2.2

1. Ejecuta `bash 2_operaciones_en_laboratorio.sh`.
2. Muestra `pwd` para fijar el directorio actual; las rutas `documentos/borrador.txt` y `entrega/...` parten de ahí.
3. Enseña la lectura con `cat`, `head` y `tail`. Si `less` está instalado, ejecuta `less README.md` para mostrar el paginador y sal con `q`.
4. Señala que el texto de práctica se actualiza dentro del laboratorio y que `cp` crea otra copia.
5. Comprueba el resultado de la copia con el mensaje de coincidencia; después muestra cómo `mv` cambia el nombre y la ubicación.
6. La lectura de una ruta ausente produce un error controlado. Finalmente, `rm --` borra solo el archivo de práctica y el script confirma su ausencia.

### 3. Comparar patrones y enlaces — 2.3

1. Ejecuta `bash 3_patrones_enlaces_y_metadatos.sh`.
2. Observa los nombres que expande `*.txt`, el patrón literal entre comillas y el archivo oculto que requiere un patrón que empiece por punto. La salida con `*.csv` muestra qué hace Bash cuando no hay coincidencias con las opciones fijadas por el script.
3. En la salida de `stat`, señala que `objetivo.txt` y `alias_duro.txt` tienen el mismo inode, mientras que `acceso_simbolico.txt` es otro objeto con una ruta al destino.
4. Después de quitar `objetivo.txt`, comprueba que el enlace duro todavía lee el contenido y que el simbólico da el error esperado.

## Cierre

Resume el hábito: identificar el directorio y el destino, hacer la operación y comprobar el resultado. La práctica no necesita privilegios y limpia sus archivos temporales al salir.

## Comprobación del vídeo

- Se distingue una ruta absoluta de una relativa y se ve que ambas pueden llegar al mismo archivo.
- Las lecturas muestran contenido observable y la copia se compara antes de moverla.
- El error de ruta inexistente se identifica como esperado y no interrumpe el script.
- El borrado se limita a un archivo temporal y se comprueba después.
- Se distingue expansión de nombres, enlace duro, enlace simbólico y metadatos.
- No aparecen archivos personales ni operaciones administrativas.
- Se explica que el vídeo está pendiente de grabación hasta que el usuario lo integre.
