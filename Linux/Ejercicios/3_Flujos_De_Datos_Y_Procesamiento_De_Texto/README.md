# Apartado 3 — Flujos de datos y procesamiento de texto

## 3.1. Tres flujos y redirecciones

Ejecuta la demostración con Bash:

```bash
bash 1_redirecciones_y_flujos.sh
```

El script crea un laboratorio temporal y lo elimina al finalizar. Produce una línea por `stdout` y otra por `stderr`, redirige ambas a archivos separados, lee un archivo por `stdin`, compara `>` con `>>` y combina los dos flujos con `2>&1`. También captura el diagnóstico de una ruta inexistente y comprueba que la salida normal quedó vacía.

Requiere Bash y utilidades habituales de GNU/Linux (`mktemp`, `cat`, `cmp`). No usa `sudo` ni modifica archivos ajenos al laboratorio temporal.

## 3.2. Tuberías

Ejecuta la demostración:

```bash
bash 2_pipeline_registros.sh
```

El script crea un registro de ejemplo con errores repetidos y ejecuta `grep | sort | uniq -c | tee`. La salida filtrada y resumida se muestra y se guarda; el diagnóstico por una ruta inexistente se captura aparte. `set -o pipefail` permite comprobar que la tubería conserva el fallo de `grep` aunque `tee` termine correctamente. El laboratorio temporal se elimina al salir.

Requiere Bash y utilidades habituales de GNU/Linux (`mktemp`, `grep`, `sort`, `uniq`, `tee`). No usa `sudo` ni modifica archivos ajenos al laboratorio temporal.
