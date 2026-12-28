#!/usr/bin/env bash
set -eu

laboratorio=$(mktemp -d "${TMPDIR:-/tmp}/linux-rutas.XXXXXX")
trap 'rm -rf -- "$laboratorio"' EXIT

mkdir -p "$laboratorio/home/alex/proyecto/docs"
printf '%s\n' 'Este es el archivo de práctica.' > "$laboratorio/home/alex/proyecto/docs/notas.txt"
archivo="$laboratorio/home/alex/proyecto/docs/notas.txt"

printf '%s\n' '== Partimos desde el directorio temporal =='
cd "$laboratorio"
pwd

printf '\n%s\n' '== Ruta relativa desde la raíz del laboratorio =='
cat home/alex/proyecto/docs/notas.txt

printf '\n%s\n' '== Entramos al proyecto con una ruta relativa =='
cd home/alex/proyecto
pwd
printf '%s\n' 'Archivo indicado desde el proyecto: docs/notas.txt'
cat docs/notas.txt

printf '\n%s\n' '== Subimos al directorio padre con .. =='
cd ..
pwd

printf '\n%s\n' '== El mismo archivo con su ruta absoluta =='
printf 'Ruta absoluta del laboratorio: %s\n' "$archivo"
cat "$archivo"

printf '\n%s\n' 'Laboratorio temporal finalizado; se eliminará al salir.'
