#!/usr/bin/env bash
set -euo pipefail

laboratorio=$(mktemp -d "${TMPDIR:-/tmp}/linux-flujos.XXXXXX")
limpiar() {
    rm -rf -- "$laboratorio"
}
trap limpiar EXIT

emitir_flujos() {
    printf '%s\n' 'resultado: tarea completada'
    printf '%s\n' 'diagnóstico: ejemplo de stderr' >&2
}

printf '%s\n' '== Separar salida normal (1) y diagnósticos (2) =='
emitir_flujos >"$laboratorio/salida.txt" 2>"$laboratorio/errores.txt"
[[ $(<"$laboratorio/salida.txt") == 'resultado: tarea completada' ]]
[[ $(<"$laboratorio/errores.txt") == 'diagnóstico: ejemplo de stderr' ]]
printf 'salida.txt:  %s\n' "$(<"$laboratorio/salida.txt")"
printf 'errores.txt: %s\n' "$(<"$laboratorio/errores.txt")"

printf '\n%s\n' '== Leer por stdin y escribir por stdout =='
printf '%s\n' 'línea de entrada' >"$laboratorio/entrada.txt"
cat <"$laboratorio/entrada.txt" >"$laboratorio/copia.txt"
cmp -- "$laboratorio/entrada.txt" "$laboratorio/copia.txt"
printf 'cat < entrada.txt > copia.txt: %s\n' "$(<"$laboratorio/copia.txt")"

printf '\n%s\n' '== > reemplaza; >> añade al final =='
printf '%s\n' 'contenido inicial' >"$laboratorio/notas.txt"
printf '%s\n' 'contenido nuevo' >"$laboratorio/notas.txt"
printf '%s\n' 'línea añadida' >>"$laboratorio/notas.txt"
printf '%s\n' 'contenido nuevo' 'línea añadida' >"$laboratorio/esperado.txt"
cmp -- "$laboratorio/esperado.txt" "$laboratorio/notas.txt"
cat -- "$laboratorio/notas.txt"

printf '\n%s\n' '== > salida 2>&1 reúne ambos flujos =='
emitir_flujos >"$laboratorio/ambos.txt" 2>&1
printf '%s\n' 'resultado: tarea completada' 'diagnóstico: ejemplo de stderr' >"$laboratorio/ambos_esperados.txt"
cmp -- "$laboratorio/ambos_esperados.txt" "$laboratorio/ambos.txt"
cat -- "$laboratorio/ambos.txt"

printf '\n%s\n' '== Capturar un error sin perder el control del ejercicio =='
if cat -- "$laboratorio/no-existe.txt" >"$laboratorio/salida_error.txt" 2>"$laboratorio/diagnostico_error.txt"; then
    printf '%s\n' 'Error: cat debía fallar con una ruta inexistente.' >&2
    exit 1
fi
[[ ! -s "$laboratorio/salida_error.txt" ]]
[[ -s "$laboratorio/diagnostico_error.txt" ]]
printf 'salida estándar vacía: comprobado\n'
printf 'diagnóstico capturado: %s\n' "$(<"$laboratorio/diagnostico_error.txt")"

printf '\n%s\n' 'Todas las comprobaciones han terminado. El laboratorio temporal se eliminará al salir.'
