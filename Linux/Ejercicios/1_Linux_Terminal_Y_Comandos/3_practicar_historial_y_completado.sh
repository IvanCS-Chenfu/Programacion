#!/usr/bin/env bash
set -euo pipefail

lab_dir="$(mktemp -d "${TMPDIR:-/tmp}/linux-terminal-1.3.XXXXXX")"

cleanup() {
    rm -rf -- "$lab_dir"
}
trap cleanup EXIT

printf 'Informe final de práctica.\n' > "$lab_dir/reporte_final.txt"
printf 'Borrador de práctica.\n' > "$lab_dir/reporte_borrador.txt"
printf 'Notas de ejemplo.\n' > "$lab_dir/notas.txt"
printf 'set show-all-if-ambiguous on\n' > "$lab_dir/.inputrc"

cd "$lab_dir"
printf 'Se abrirá una Bash interactiva aislada en una carpeta temporal.\n'
printf 'Practica con la guía del README; escribe exit para cerrar y limpiar la carpeta.\n'

env -i \
    HOME="$lab_dir" \
    PATH="$PATH" \
    TERM="${TERM:-dumb}" \
    HISTFILE="$lab_dir/.bash_history" \
    INPUTRC="$lab_dir/.inputrc" \
    PS1='linux-lab$ ' \
    bash --noprofile --norc -i
