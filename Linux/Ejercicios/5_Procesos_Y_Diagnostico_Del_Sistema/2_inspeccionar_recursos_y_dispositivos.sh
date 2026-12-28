#!/usr/bin/env bash

set -euo pipefail

if (( $# > 1 )); then
    printf 'Uso: bash %s [ruta_existente]\n' "${0##*/}" >&2
    exit 2
fi

ruta=${1:-.}
if [[ ! -e $ruta ]]; then
    printf 'Error: la ruta no existe: %s\n' "$ruta" >&2
    exit 2
fi

printf 'Observación de solo lectura; ruta de referencia: %s\n' "$ruta"

printf '\n=== Procesos (instantánea ordenada por %%CPU) ===\n'
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | sed -n '1,8p'

printf '\n=== Vista dinámica de CPU y memoria (una muestra de top) ===\n'
top -b -n 1 | sed -n '1,8p'

printf '\n=== Memoria y swap ===\n'
free -h

printf '\n=== Espacio y tipo del sistema de archivos de la ruta ===\n'
df -hT -- "$ruta"

printf '\n=== Espacio atribuido a la ruta ===\n'
du -sh -- "$ruta"

printf '\n=== Dispositivos de bloques, sistemas de archivos y montajes ===\n'
lsblk -o NAME,TYPE,SIZE,FSTYPE,MOUNTPOINTS

printf '\n=== Montaje que contiene la ruta ===\n'
findmnt --target "$ruta" -o TARGET,SOURCE,FSTYPE,OPTIONS

printf '\nFin: no se crearon archivos ni se modificó la configuración del sistema.\n'
