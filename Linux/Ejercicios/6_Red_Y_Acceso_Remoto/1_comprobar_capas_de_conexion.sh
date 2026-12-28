#!/usr/bin/env bash

set -euo pipefail

uso() {
    printf 'Uso: bash %s nombre puerto_tcp\n' "${0##*/}" >&2
    exit 2
}

if (( $# != 2 )); then
    uso
fi

nombre=$1
puerto=$2
[[ -n $nombre && $puerto =~ ^[0-9]{1,5}$ ]] || uso
puerto_num=$((10#$puerto))
(( puerto_num >= 1 && puerto_num <= 65535 )) || uso

for comando in getent ip timeout awk; do
    if ! command -v "$comando" >/dev/null 2>&1; then
        printf 'Error: falta el comando necesario: %s\n' "$comando" >&2
        exit 127
    fi
done

printf '1. Resolución del nombre mediante NSS (IPv4): %s\n' "$nombre"
if direcciones=$(timeout 5 getent ahostsv4 "$nombre" 2>/dev/null); then
    direccion=$(awk 'NR == 1 { print $1; exit }' <<< "$direcciones")
else
    direccion=''
fi
if [[ -z $direccion ]]; then
    printf 'No se obtuvo una dirección IPv4; revisa el nombre y la resolución configurada.\n' >&2
    exit 1
fi
printf 'Dirección elegida: %s\n' "$direccion"

printf '\n2. Ruta que calcula el kernel para %s:\n' "$direccion"
if ruta=$(ip -4 route get "$direccion" 2>&1); then
    printf '%s\n' "$ruta"
else
    printf '%s\n' "$ruta" >&2
    printf 'No se pudo calcular una ruta IPv4 para el destino.\n' >&2
    exit 3
fi

printf '\n3. Apertura TCP a %s:%s (máximo 3 segundos):\n' "$direccion" "$puerto_num"
if timeout 3 bash -c 'exec 3<>"/dev/tcp/$1/$2"' bash "$direccion" "$puerto_num" >/dev/null 2>&1; then
    printf 'Se abrió una conexión TCP al puerto. Esto no comprueba la respuesta de la aplicación.\n'
else
    estado=$?
    printf 'No se abrió la conexión TCP (puerto cerrado, filtrado o tiempo agotado; estado de prueba %s).\n' "$estado" >&2
    exit 4
fi
