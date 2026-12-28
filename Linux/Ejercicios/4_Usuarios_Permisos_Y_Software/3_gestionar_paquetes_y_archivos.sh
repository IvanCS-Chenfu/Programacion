#!/usr/bin/env bash

set -euo pipefail

modo_instalar=0
if (( $# == 1 )) && [[ $1 == --instalar-y-retirar ]]; then
    modo_instalar=1
elif (( $# != 0 )); then
    printf 'Uso: bash %s [--instalar-y-retirar]\n' "${0##*/}" >&2
    exit 2
fi

for herramienta in apt-cache apt-get dpkg-query tar gzip diff mktemp; do
    if ! command -v "$herramienta" >/dev/null 2>&1; then
        printf 'Falta una herramienta requerida: %s\n' "$herramienta" >&2
        exit 1
    fi
done

umask 077
laboratorio=$(mktemp -d "${TMPDIR:-/tmp}/linux-paquetes.XXXXXX")
intento_instalar=0

paquete_instalado() {
    local estado
    estado=$(dpkg-query -W -f='${db:Status-Abbrev}' tree 2>/dev/null || true)
    [[ $estado == ii* ]]
}

paquete_en_instalacion() {
    local estado
    estado=$(dpkg-query -W -f='${db:Status-Abbrev}' tree 2>/dev/null || true)
    [[ $estado == i* ]]
}

limpiar() {
    if (( intento_instalar )) && paquete_en_instalacion; then
        printf 'Aviso: tree sigue instalado o en un estado parcial; inspecciónalo con dpkg-query y retíralo con sudo apt-get remove tree.\n' >&2
    fi
    rm -rf -- "$laboratorio"
}
trap limpiar EXIT

printf 'Identidad del proceso: '
id
printf '\nLaboratorio temporal: %s\n' "$laboratorio"

printf '\nDisponibilidad y procedencia de tree según el índice APT local:\n'
apt-cache policy tree

printf '\nEstado instalado de tree:\n'
if paquete_instalado; then
    dpkg-query -W -f='  ${db:Status-Abbrev} ${Package} ${Version}\n' tree
else
    printf '  No instalado.\n'
fi

printf '\nPlan simulado; esta orden no instala ni retira paquetes:\n'
if ! apt-get -s install tree; then
    printf 'No se pudo simular la instalación. Comprueba el índice APT y la conectividad en Ubuntu.\n' >&2
    exit 1
fi

if (( modo_instalar )); then
    if [[ -r /etc/os-release ]]; then
        . /etc/os-release
    fi
    if [[ ${ID:-} != ubuntu || ${VERSION_ID:-} != 24.04 ]]; then
        printf 'La instalación real de este ejemplo solo está permitida en una VM Ubuntu 24.04 desechable.\n' >&2
        exit 2
    fi
    if paquete_instalado; then
        printf 'tree ya estaba instalado; no se modificará para evitar retirar una instalación ajena a la práctica.\n' >&2
        exit 2
    fi
    if ! command -v sudo >/dev/null 2>&1; then
        printf 'El modo de instalación requiere sudo disponible para la cuenta.\n' >&2
        exit 1
    fi
    printf '\nLa práctica instalará tree en esta VM y lo retirará al terminar. Escribe INSTALAR para continuar: '
    respuesta=''
    if ! read -r respuesta || [[ $respuesta != INSTALAR ]]; then
        printf '\nCancelado; no se ha instalado ningún paquete.\n'
        exit 0
    fi
    intento_instalar=1
    sudo apt-get install tree
    if ! paquete_instalado; then
        printf 'APT terminó, pero no se pudo confirmar que tree esté instalado.\n' >&2
        exit 1
    fi
    printf '\nVersión instalada:\n'
    tree --version
    printf '\nRetirando el paquete de práctica:\n'
    sudo apt-get remove tree
    if paquete_en_instalacion; then
        printf 'tree continúa instalado o en un estado parcial; retíralo manualmente con sudo apt-get remove tree.\n' >&2
        exit 1
    fi
    intento_instalar=0
    printf 'tree ya no figura instalado. apt-get remove conserva los archivos de configuración si los hubiera.\n'
fi

origen="$laboratorio/origen"
restaurado="$laboratorio/restaurado"
mkdir -- "$origen" "$restaurado"
mkdir -- "$origen/datos"
printf 'Configuración de ejemplo\n' > "$origen/README.txt"
printf 'id,nombre\n1,ejemplo\n' > "$origen/datos/registro.csv"

archivo_tar="$laboratorio/ejemplo.tar"
archivo_comprimido="$laboratorio/ejemplo.tar.gz"
printf '\nCreando un archivo tar sin compresión y otro comprimido con gzip:\n'
tar -cf "$archivo_tar" -C "$origen" .
tar -czf "$archivo_comprimido" -C "$origen" .
ls -lh -- "$archivo_tar" "$archivo_comprimido"

printf '\nLista del archivo tar:\n'
tar -tf "$archivo_tar"
printf '\nLista del tar.gz antes de extraerlo:\n'
tar -tzf "$archivo_comprimido"

printf '\nExtrayendo el tar.gz en una carpeta temporal vacía y comparando el resultado:\n'
tar -xzf "$archivo_comprimido" -C "$restaurado"
if diff -r -- "$origen" "$restaurado"; then
    printf 'Restauración verificada: los archivos extraídos coinciden con el origen.\n'
else
    printf 'La comparación encontró diferencias en la restauración.\n' >&2
    exit 1
fi

printf '\nLa limpieza automática retirará todos los datos temporales al terminar.\n'
