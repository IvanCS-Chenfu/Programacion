#!/usr/bin/env bash

printf '1. cd es un comando interno de Bash\n'
type -a cd
help cd

printf '\n2. ls se resuelve como un programa externo\n'
type -a ls

printf '\n3. help es para ayuda integrada en Bash; ls tiene su propia ayuda\n'
if help ls; then
    printf 'Bash encontró un tema de ayuda para ls.\n'
else
    printf 'Bash no tiene un tema integrado para ls; consulta ls --help o man ls.\n'
fi

printf '\n4. Ayuda de ls\n'
ls --help

printf '\n5. Un argumento con espacios se conserva como una palabra\n'
printf '<%s>\n' 'archivo con espacios'
