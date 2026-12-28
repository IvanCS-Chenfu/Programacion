#!/usr/bin/env bash

# Muestra datos del sistema y del intérprete que ejecuta este script.
if [[ -r /etc/os-release ]]; then
    # os-release usa asignaciones de shell y es el formato estándar de identificación.
    source /etc/os-release
    printf 'Distribución: %s\n' "${PRETTY_NAME:-desconocida}"
else
    printf 'Distribución: no se pudo leer /etc/os-release\n'
fi

printf 'Kernel: %s\n' "$(uname -sr)"
printf 'Intérprete de este script: Bash %s\n' "${BASH_VERSION:-desconocido}"
