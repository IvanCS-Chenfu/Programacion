#!/usr/bin/env bash
set -euo pipefail

uso() {
    cat <<'EOF'
Uso: bash 1_inspeccionar_identidad_y_grupos.sh [--solo-lectura|--con-sudo]

  --solo-lectura  muestra la identidad y los grupos actuales (opción predeterminada)
  --con-sudo      además ejecuta `sudo id` para comparar la identidad del proceso
EOF
}

if [[ "$#" -gt 1 ]]; then
    uso >&2
    exit 2
fi

modo=${1:---solo-lectura}
case "$modo" in
    --solo-lectura|--con-sudo) ;;
    *)
        uso >&2
        exit 2
        ;;
esac

usuario=$(id -un)
grupo_principal=$(id -gn)

printf '%s\n' '== Cuenta actual =='
whoami

printf '\n%s\n' '== Identificadores y grupos del proceso =='
id
groups

printf '\n%s\n' '== Entradas consultadas mediante NSS con getent =='
printf 'Usuario %s:\n' "$usuario"
getent passwd "$usuario"
printf 'Grupo principal %s:\n' "$grupo_principal"
getent group "$grupo_principal"

if [[ "$modo" == '--con-sudo' ]]; then
    if ! command -v sudo >/dev/null 2>&1; then
        printf '%s\n' 'No se encontró sudo en este entorno.' >&2
        exit 127
    fi

    printf '\n%s\n' '== Identidad del comando autorizado mediante sudo =='
    printf '%s\n' 'sudo puede solicitar autenticación; `id` no modifica el sistema.'
    if sudo id; then
        printf '%s\n' 'Compara el UID y los grupos mostrados arriba y abajo.'
    else
        estado_sudo=$?
        printf 'sudo no pudo ejecutar id (estado %s). Revisa la autorización de la cuenta.\n' "$estado_sudo" >&2
        exit "$estado_sudo"
    fi
fi
