# Apartado 5 — Procesos y diagnóstico del sistema

## 5.1. Procesos, trabajos y señales

Ejecuta el laboratorio seguro:

```bash
bash 1_experimentar_procesos_y_senales.sh
```

El script inicia solo `sleep 300`, captura su PID con `$!`, lo muestra mediante `jobs -l` y `ps`, y envía `SIGTERM` a ese PID. `wait` comprueba la terminación; Bash devuelve normalmente `143` cuando el hijo termina por `SIGTERM` (128 + 15). Si el script sale antes, su limpieza solicita `SIGTERM` al mismo proceso que lanzó. No requiere `sudo`.

Para practicar el control interactivo de trabajos en la misma terminal, escribe:

```bash
sleep 300
```

Pulsa `Ctrl+Z`, consulta `jobs -l`, reanuda con `bg %1` y vuelve a primer plano con `fg %1`. Una vez esté en primer plano, `Ctrl+C` envía normalmente `SIGINT` al grupo foreground y termina el `sleep`. Estos pasos no se ejecutan dentro del script porque `fg` y `bg` controlan trabajos de una shell interactiva.

### Guion breve para el vídeo del apartado 5

1. Ejecuta `sleep 300`, pulsa `Ctrl+Z` y compara el número de trabajo de `jobs -l` con su PID.
2. Usa `bg %1` y luego `fg %1`; muestra que cambia de plano y no se crea un proceso nuevo.
3. Pulsa `Ctrl+C` para terminar el proceso de prueba en primer plano y explica `SIGINT`.
4. Ejecuta el script para ver `$!`, `ps`, `SIGTERM` y el estado de `wait` con un proceso aislado.
5. Cierra aclarando que `SIGKILL` no permite limpieza normal y se reserva para el último recurso.

**Criterio de comprobación:** deben verse el job y el PID como identificadores diferentes, la suspensión/reanudación y la terminación del proceso de prueba sin enviar señales a otros procesos.
