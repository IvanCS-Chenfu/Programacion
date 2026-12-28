# Guion — Vídeo integrado del apartado 1

## Propósito

Mostrar en una terminal una secuencia breve que conecte la consulta de ayuda (1.2) con el autocompletado y el historial (1.3), y hacer visible la revisión del contexto antes de repetir una orden.

**Duración orientativa:** 3–4 minutos.

## Preparación

- Usa Ubuntu 24.04 o un entorno compatible.
- Abre una terminal y sitúate en `repo/Linux/Ejercicios/1_Linux_Terminal_Y_Comandos`.
- Ten disponibles `2_consultar_comandos_y_ayuda.sh` y `3_practicar_historial_y_completado.sh`.
- No escribas contraseñas ni datos personales durante la grabación.

## Secuencia de grabación

### 1. Identificar tipo y ayuda — 1.2

1. Ejecuta `type -t cd` y comenta que Bash responde `builtin`.
2. Ejecuta `help cd` y muestra brevemente la ayuda integrada, sin leerla entera.
3. Ejecuta `type -t ls` y luego `help ls`. Explica que el diagnóstico esperado indica que `ls` no es un tema de ayuda de Bash.
4. Ejecuta `ls --help` y enseña la forma general de uso y una opción. Basta con mostrar unas líneas representativas; no hace falta recorrer toda la salida.

### 2. Completar nombres — 1.3

1. Ejecuta `bash 3_practicar_historial_y_completado.sh`.
2. Dentro del laboratorio, escribe `ls rep` y pulsa Tab. Señala las dos coincidencias y explica por qué el prefijo todavía no elige una.
3. Pulsa Ctrl+A y Ctrl+K para limpiar la línea sin ejecutarla.
4. Escribe `cat reporte_f`, pulsa Tab y después Intro. Muestra `Informe final de práctica.`

### 3. Recuperar y revisar una orden — 1.3

1. Ejecuta `history` y recupera una orden segura con ↑. Antes de Intro, señala que la línea recuperada sigue siendo editable.
2. Ejecuta `cd /tmp` y después `pwd`.
3. Usa ↑ hasta recuperar `cat reporte_final.txt`. Señala que es una ruta relativa del directorio anterior y limpia la línea con Ctrl+A y Ctrl+K, sin ejecutarla.
4. Escribe `exit` para cerrar el laboratorio. La carpeta y el historial temporales se eliminan al salir.

## Cierre

Resume el criterio: Tab y el historial ahorran escritura, pero no verifican que el destino ni el efecto sean los correctos. Antes de ejecutar, comprueba el directorio, la ruta y la orden completa.

## Comprobación del vídeo

- Se distingue `help` de Bash de la ayuda propia de `ls`.
- Se ven las dos coincidencias y una finalización única.
- Se recupera una orden relativa después de cambiar de directorio y se cancela antes de ejecutar.
- No aparecen contraseñas, archivos personales ni operaciones administrativas.
- Se sale del laboratorio con `exit` y el guion no afirma que el vídeo esté grabado.
