# Apartado 1 — Linux, terminal y comandos

## 1.1. Identificar el entorno

El script `1_identificar_entorno.sh` muestra el nombre de la distribución, la versión del kernel y la versión de Bash que está ejecutando el propio script. Es de solo lectura y no necesita privilegios administrativos.

### Requisitos

- Bash.
- `/etc/os-release`, usado para identificar la distribución.
- `uname`, disponible en Ubuntu para consultar el kernel.

### Ejecución

Desde esta carpeta:

```bash
bash 1_identificar_entorno.sh
```

En Ubuntu 24.04 se espera una salida con `Ubuntu 24.04...`, `Linux` y una versión de Bash. Los valores del kernel y de Bash dependen del sistema donde se ejecute.

El resultado identifica el intérprete de este script, que es Bash porque se invoca con `bash`. No demuestra qué shell interactiva abrió la terminal ni identifica la aplicación de terminal gráfica. El diagrama de la wiki explica esas piezas y su relación.
