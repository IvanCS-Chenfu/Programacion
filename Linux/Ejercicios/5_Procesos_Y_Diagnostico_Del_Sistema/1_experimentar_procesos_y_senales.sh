#!/usr/bin/env bash

set -euo pipefail

if (( $# != 0 )); then
    printf 'Uso: bash %s\n' "${0##*/}" >&2
    exit 2
fi

pid=''

limpiar() {
    if [[ -n $pid ]] && kill -0 "$pid" 2>/dev/null; then
        kill -TERM "$pid" 2>/dev/null || true
        wait "$pid" 2>/dev/null || true
    fi
}
trap limpiar EXIT

printf 'Se iniciará únicamente un proceso sleep de prueba.\n\n'
sleep 300 &
pid=$!

printf 'PID del proceso iniciado mediante $!: %s\n' "$pid"
printf '\nTrabajo que muestra esta shell con jobs -l:\n'
jobs -l
printf '\nInstantánea del proceso con ps:\n'
ps -o pid,ppid,stat,cmd -p "$pid"

printf '\nEnviando SIGTERM solo al PID de este sleep:\n'
kill -TERM "$pid"
if wait "$pid"; then
    estado_espera=0
else
    estado_espera=$?
fi
pid=''

printf 'Estado que devuelve wait en Bash: %s\n' "$estado_espera"
if (( estado_espera != 128 + 15 )); then
    printf 'El proceso no terminó con el estado esperado para SIGTERM.\n' >&2
    exit 1
fi

printf 'El proceso de prueba terminó tras SIGTERM; no se señaló ningún otro PID.\n'
