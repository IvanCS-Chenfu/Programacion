#!/usr/bin/env bash
set -euo pipefail

laboratorio=$(mktemp -d "${TMPDIR:-/tmp}/linux-busqueda.XXXXXX")
limpiar() {
    rm -rf -- "$laboratorio"
}
trap limpiar EXIT

registros="$laboratorio/registros de servicio"
mkdir -p -- "$registros/turno de noche"

registro_principal="$registros/servicio principal.log"
registro_secundario="$registros/turno de noche/diario.log"
diagnostico_error="$laboratorio/diagnostico_error.txt"
printf '%s\n' \
    '2026-12-01T10:00|INFO|servicio iniciado' \
    '2026-12-01T10:01|ERROR|conexión perdida' >"$registro_principal"
printf '%s\n' \
    '2026-12-01T22:00|WARN|reintento' \
    '2026-12-01T22:01|ERROR|respuesta no válida' >"$registro_secundario"
printf '%s\n' 'Este archivo no contiene registros del servicio.' >"$registros/notas.txt"

printf '%s\n' '== Buscar archivos por nombre con find =='
find "$registros" -type f -name '*.log' -print | sort
numero_registros=$(find "$registros" -type f -name '*.log' -print | wc -l)
[[ "$numero_registros" -eq 2 ]]

printf '\n%s\n' '== Buscar contenido con grep, pasando nombres con NUL =='
coincidencias=$(find "$registros" -type f -name '*.log' -print0 \
    | xargs -0 -r grep -h -n -F '|ERROR|')
printf '%s\n' "$coincidencias"

printf '\n%s\n' '== Extraer el nivel y contar las coincidencias =='
niveles=$(printf '%s\n' "$coincidencias" | cut -d '|' -f 2)
printf '%s\n' "$niveles"
numero_errores=$(printf '%s\n' "$niveles" | wc -l)
[[ "$numero_errores" -eq 2 ]]
printf 'Líneas con nivel ERROR: %s\n' "$numero_errores"

printf '\n%s\n' '== Distinguir una búsqueda sin coincidencias =='
if grep -Fq '|CRITICAL|' "$registro_principal"; then
    printf '%s\n' 'Error: no se esperaba encontrar el nivel CRITICAL.' >&2
    exit 1
else
    estado_grep=$?
fi
[[ "$estado_grep" -eq 1 ]]
printf '%s\n' 'grep terminó con estado 1: el patrón no aparece en este archivo.'

printf '\n%s\n' '== Distinguir un error de acceso a un archivo =='
if grep -Fq '|ERROR|' "$laboratorio/no-existe.log" 2>"$diagnostico_error"; then
    printf '%s\n' 'Error: grep no debía poder leer una ruta inexistente.' >&2
    exit 1
else
    estado_grep=$?
fi
[[ "$estado_grep" -eq 2 ]]
[[ -s "$diagnostico_error" ]]
printf 'grep terminó con estado 2 y su diagnóstico se capturó aparte.\n'

printf '\n%s\n' 'Todas las comprobaciones han terminado. El laboratorio temporal se eliminará al salir.'
