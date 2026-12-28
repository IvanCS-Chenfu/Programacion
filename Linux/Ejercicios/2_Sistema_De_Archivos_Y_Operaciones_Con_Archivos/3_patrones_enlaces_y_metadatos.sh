#!/usr/bin/env bash
set -eu

laboratorio=$(mktemp -d "${TMPDIR:-/tmp}/linux-enlaces.XXXXXX")
limpiar() {
    rm -rf -- "$laboratorio"
}
trap limpiar EXIT

proyecto="$laboratorio/proyecto"
mkdir -p "$proyecto/documentos"
cd "$proyecto/documentos"

printf '%s\n' 'Informe de práctica.' > informe.txt
printf '%s\n' 'Notas de prueba.' > 'notas con espacios.txt'
printf '%s\n' 'Configuración de ejemplo.' > .ajustes.txt
printf '%s\n' 'Guía de referencia.' > guia.md

shopt -u dotglob nullglob failglob
unset GLOBIGNORE

printf '%s\n' '== Expansión de *.txt: los nombres con espacios siguen siendo un argumento =='
printf '<%s>\n' *.txt

printf '\n%s\n' '== Entrecomillar el patrón lo deja literal =='
printf '<%s>\n' "*.txt"

printf '\n%s\n' '== Los nombres que empiezan por punto requieren un patrón explícito =='
printf '<%s>\n' .*.txt

printf '\n%s\n' '== Sin coincidencias, Bash deja el patrón literal en esta configuración =='
printf '<%s>\n' *.csv

printf '\n%s\n' '== Crear enlaces al mismo archivo =='
printf '%s\n' 'Contenido compartido por los nombres enlazados.' > objetivo.txt
ln -- objetivo.txt alias_duro.txt
ln -s -- objetivo.txt acceso_simbolico.txt
stat -c '%n | inode=%i | enlaces=%h | tipo=%F' objetivo.txt alias_duro.txt acceso_simbolico.txt

printf '\n%s\n' '== Los dos enlaces permiten leer el destino mientras existe =='
cat alias_duro.txt
cat acceso_simbolico.txt

printf '\n%s\n' '== Al quitar el nombre original, el enlace duro conserva el archivo =='
rm -- objetivo.txt
cat alias_duro.txt

printf '\n%s\n' '== El enlace simbólico queda roto porque su ruta ya no existe =='
if cat acceso_simbolico.txt; then
    printf '%s\n' 'Error: el enlace simbólico no debía encontrar su destino.' >&2
    exit 1
else
    printf '%s\n' 'Fallo esperado: el destino del enlace simbólico ya no existe.'
fi

printf '\n%s\n' 'Fin de la práctica; el laboratorio temporal se eliminará al salir.'
