#!/usr/bin/env bash
set -euo pipefail

laboratorio=$(mktemp -d "${TMPDIR:-/tmp}/linux-pipeline.XXXXXX")
limpiar() {
    rm -rf -- "$laboratorio"
}
trap limpiar EXIT

registro="$laboratorio/servicio.log"
diagnosticos="$laboratorio/diagnosticos.txt"
resumen="$laboratorio/resumen.txt"
archivo_ausente="$laboratorio/no-existe.log"

cat >"$registro" <<'EOF'
INFO servicio iniciado
ERROR servicio no disponible
INFO reintento programado
ERROR servicio no disponible
EOF

printf '%s\n' '== Filtrar, ordenar, contar y mostrar/guardar el resultado =='
printf '%s\n' 'La entrada de una etapa alimenta la siguiente; tee conserva una copia del resumen.'

if grep -h -F 'ERROR' "$registro" "$archivo_ausente" 2>"$diagnosticos" \
    | sort \
    | uniq -c \
    | tee "$resumen"; then
    printf '%s\n' 'Error: grep debía informar que faltaba un archivo.' >&2
    exit 1
else
    estado_pipeline=$?
fi

[[ "$estado_pipeline" -eq 2 ]]
grep -Eq '^ *2 ERROR servicio no disponible$' "$resumen"
[[ -s "$diagnosticos" ]]
grep -Fq 'no-existe.log' "$diagnosticos"

printf '\n%s\n' '== Comprobaciones =='
printf 'Resumen guardado por tee: %s\n' "$(<"$resumen")"
printf 'Diagnóstico de grep capturado aparte: sí\n'
printf 'Estado del pipeline con pipefail: %s (fallo de grep conservado)\n' "$estado_pipeline"
printf '%s\n' 'Todas las comprobaciones han terminado. El laboratorio temporal se eliminará al salir.'
