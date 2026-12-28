#!/usr/bin/env bash
set -eu

laboratorio=$(mktemp -d "${TMPDIR:-/tmp}/linux-operaciones.XXXXXX")
limpiar() {
    rm -rf -- "$laboratorio"
}
trap limpiar EXIT

proyecto="$laboratorio/proyecto"
mkdir -p "$proyecto/documentos" "$proyecto/entrega"
cd "$proyecto"

printf '%s\n' \
    'Borrador de documentación' \
    'Responsable: Alex' \
    'Estado: En preparación' \
    'Siguiente paso: revisión' > documentos/borrador.txt

printf '%s\n' '== Directorio de trabajo =='
pwd

printf '\n%s\n' '== Leer el archivo completo =='
cat documentos/borrador.txt

printf '\n%s\n' '== Leer solo el comienzo y el final =='
head -n 2 documentos/borrador.txt
tail -n 1 documentos/borrador.txt

printf '\n%s\n' '== Actualizar el borrador de práctica =='
printf '%s\n' \
    'Resumen de documentación' \
    'Responsable: Alex' \
    'Estado: Revisado' \
    'Siguiente paso: Entrega' > documentos/borrador.txt
cat documentos/borrador.txt

printf '\n%s\n' '== Copiar y comprobar el contenido =='
cp -- documentos/borrador.txt entrega/copia.txt
if cmp -s -- documentos/borrador.txt entrega/copia.txt; then
    printf '%s\n' 'Copia comprobada: el contenido coincide.'
else
    printf '%s\n' 'Error: la copia no coincide.' >&2
    exit 1
fi

printf '\n%s\n' '== Mover y renombrar la copia =='
mv -- entrega/copia.txt entrega/resumen-final.txt
ls -l entrega

printf '\n%s\n' '== Error de lectura controlado =='
if cat documentos/archivo_que_no_existe.txt; then
    printf '%s\n' 'Error: el archivo de prueba no debía existir.' >&2
    exit 1
else
    printf '%s\n' 'Fallo esperado: la ruta no existe; no se ha borrado ningún archivo.'
fi

printf '\n%s\n' '== Borrar un archivo concreto del laboratorio =='
rm -- entrega/resumen-final.txt
if [[ ! -e entrega/resumen-final.txt ]]; then
    printf '%s\n' 'Borrado comprobado.'
else
    printf '%s\n' 'Error: el archivo sigue presente.' >&2
    exit 1
fi

printf '\n%s\n' 'Fin de la práctica; el laboratorio temporal se eliminará al salir.'
