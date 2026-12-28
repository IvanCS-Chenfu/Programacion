#!/usr/bin/env bash

set -euo pipefail

if (( $# != 0 )); then
    printf 'Uso: bash %s\n' "${0##*/}" >&2
    exit 2
fi

directorio=$(mktemp -d "${TMPDIR:-/tmp}/linux-diagnostico.XXXXXX")
trap 'rm -rf -- "$directorio"' EXIT

configuracion="$directorio/servicio.conf"
registro="$directorio/diagnostico.log"

comprobar_configuracion() {
    if [[ -r $configuracion ]] && grep -Fxq 'modo=activo' "$configuracion"; then
        printf 'OK: configuración legible y modo activo.\n'
        return 0
    fi

    printf 'ERROR: falta una configuración legible con modo=activo.\n'
    return 2
}

registrar_comprobacion() {
    local fase=$1
    local salida
    local estado
    local momento

    if salida=$(comprobar_configuracion); then
        estado=0
    else
        estado=$?
    fi

    momento=$(date --iso-8601=seconds)
    printf '%s | %s | estado=%s | %s\n' "$momento" "$fase" "$estado" "$salida" >> "$registro"
    return "$estado"
}

printf 'Caso de diagnóstico aislado; los archivos se guardan en un temporal y se eliminan al salir.\n'
printf 'Síntoma observado: la comprobación de configuración falla.\n'
printf 'Hipótesis: falta el archivo que necesita el servicio de prueba.\n\n'

if registrar_comprobacion 'antes de corregir'; then
    estado_esperado=0
else
    estado_esperado=$?
fi
if (( estado_esperado != 2 )); then
    printf 'Error: se esperaba reproducir el fallo por configuración ausente.\n' >&2
    exit 1
fi

printf 'Prueba de la hipótesis: crear la configuración esperada en el temporal.\n'
printf 'modo=activo\n' > "$configuracion"

if registrar_comprobacion 'después de corregir'; then
    estado_esperado=0
else
    estado_esperado=$?
fi
if (( estado_esperado != 0 )); then
    printf 'Error: la comprobación no se recuperó tras añadir la configuración.\n' >&2
    exit 1
fi

printf '\nRegistro con hora, fase, código de salida y mensaje:\n'
cat "$registro"
printf '\nConclusión: el fallo se reprodujo y desapareció al corregir la causa prevista.\n'
printf 'La comprobación repitió el mismo criterio; no se inició ni modificó ningún servicio real.\n'
