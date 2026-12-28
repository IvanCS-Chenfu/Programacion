#!/usr/bin/env bash

set -euo pipefail

if (( $# != 0 )); then
    printf 'Uso: bash %s\n' "${0##*/}" >&2
    exit 2
fi

umask 077
lab_dir=$(mktemp -d "${TMPDIR:-/tmp}/linux-permisos.XXXXXX")

limpiar() {
    chmod u+rwx "$lab_dir" 2>/dev/null || true
    rm -rf -- "$lab_dir"
}
trap limpiar EXIT

archivo="$lab_dir/informe.txt"
directorio="$lab_dir/compartido"
printf 'Contenido de ejemplo\n' > "$archivo"
mkdir -- "$directorio"

printf 'Identidad del proceso: '
id
printf '\nLaboratorio temporal: %s\n' "$lab_dir"

chmod 640 "$archivo"
chmod 750 "$directorio"
printf '\nPermisos iniciales (archivo 640, directorio 750):\n'
stat -c '  %A (%a) %n' "$archivo" "$directorio"
printf '  Archivo: propietario rw-, grupo r--, otros ---.\n'
printf '  Directorio: propietario rwx, grupo r-x, otros ---.\n'

printf '\nAplicando al archivo la forma simbólica chmod u=rw,g=r,o= ...\n'
chmod u=rw,g=r,o= "$archivo"
stat -c '  Resultado: %A (%a) %n' "$archivo"

chmod 400 "$archivo"
printf '\nArchivo en modo 400 (solo lectura para su propietario):\n'
stat -c '  %A (%a) %n' "$archivo"
if (( EUID == 0 )); then
    printf '  No se intenta demostrar la denegación: root puede saltarse permisos ordinarios.\n'
else
    if { printf 'cambio\n' >> "$archivo"; } 2>/dev/null; then
        printf '  ERROR: el proceso pudo escribir donde se esperaba una denegación.\n' >&2
        exit 1
    else
        printf '  Escritura rechazada como se esperaba; el archivo conserva su contenido.\n'
    fi
fi

chmod 500 "$directorio"
printf '\nDirectorio en modo 500 (lectura y búsqueda, sin escritura para su propietario):\n'
stat -c '  %A (%a) %n' "$directorio"
if (( EUID == 0 )); then
    printf '  No se intenta demostrar la denegación: root puede saltarse permisos ordinarios.\n'
else
    if touch "$directorio/nuevo.txt" 2>/dev/null; then
        printf '  ERROR: el proceso pudo crear una entrada donde se esperaba una denegación.\n' >&2
        exit 1
    else
        printf '  Creación de una entrada rechazada como se esperaba.\n'
    fi
fi

printf '\nLa limpieza automática retirará el laboratorio temporal al terminar.\n'
