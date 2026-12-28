# Apartado 4 — Usuarios, permisos y software

## 4.1. Identidad, grupos y privilegios

Ejecuta la inspección de solo lectura:

```bash
bash 1_inspeccionar_identidad_y_grupos.sh
```

El script muestra el usuario actual, los UID/GID y grupos del proceso, y las entradas que devuelve `getent` para el usuario y el grupo principal. No cambia cuentas, grupos ni archivos.

En una máquina virtual Ubuntu con una cuenta autorizada para usar `sudo`, puedes comparar la identidad normal con la del proceso elevado:

```bash
bash 1_inspeccionar_identidad_y_grupos.sh --con-sudo
```

`sudo id` puede pedir autenticación; solo consulta la identidad del proceso y no modifica el sistema. Si la cuenta no está autorizada, el script informa del estado de error. Requiere Bash y utilidades habituales de Ubuntu (`id`, `whoami`, `groups`, `getent`; `sudo` solo para el modo opcional).

## 4.2. Permisos de archivos y directorios

Ejecuta el laboratorio temporal de permisos:

```bash
bash 2_diagnosticar_permisos.sh
```

El script crea un archivo y un directorio bajo una carpeta temporal privada, muestra los modos `640`, `750`, `400` y `500` con `stat`, y comprueba dos denegaciones esperadas: escribir en un archivo de solo lectura y crear una entrada en un directorio sin permiso de escritura. Al salir elimina el laboratorio, también si se interrumpe el script.

No usa `sudo` ni cambia archivos externos. Para observar las denegaciones, ejecútalo como una cuenta normal: si se ejecuta como `root`, el script lo indica y omite esas dos comprobaciones, porque `root` puede superar los permisos ordinarios. Requiere Bash y utilidades habituales de Ubuntu (`mktemp`, `chmod`, `stat`, `mkdir`, `touch`, `id`, `rm`).

La figura [2_matriz_permisos_archivos_directorios.svg](../../Figuras/4_Usuarios_Permisos_Y_Software/2_matriz_permisos_archivos_directorios.svg) compara qué significan `r`, `w` y `x` para archivos y directorios.

## 4.3. Paquetes y archivos comprimidos

Ejecuta la consulta de APT y el laboratorio de `tar`:

```bash
bash 3_gestionar_paquetes_y_archivos.sh
```

El modo normal consulta la versión candidata y la procedencia de `tree`, muestra su estado instalado y simula la instalación con `apt-get -s`; no modifica paquetes. Después crea un archivo `.tar` y otro `.tar.gz` con datos de ejemplo, lista ambos, extrae el comprimido en otra carpeta temporal y compara el resultado con el origen. Todo el laboratorio de archivos se elimina al salir.

La instalación real es opcional y debe hacerse solo en una VM Ubuntu 24.04 desechable:

```bash
bash 3_gestionar_paquetes_y_archivos.sh --instalar-y-retirar
```

La opción exige escribir `INSTALAR`, no continúa si `tree` ya estaba instalado y deja que APT muestre el plan y pida confirmación tanto al instalar como al retirar. No uses esta opción en un sistema que quieras conservar. Si una interrupción deja `tree` instalado o en un estado parcial, el script avisa y muestra cómo inspeccionarlo y retirarlo. `apt-get remove` quita el programa, pero conserva los archivos de configuración si los hubiera; `purge` es otra operación y no forma parte de esta práctica.

Requiere Bash, APT, `dpkg-query`, GNU `tar`, `gzip`, `diff` y utilidades habituales de Ubuntu. La parte de APT depende de que el índice local incluya un candidato para `tree`; el script no ejecuta `apt update` automáticamente.

Para comprobar el manejo de argumentos, `bash 3_gestionar_paquetes_y_archivos.sh --argumento-invalido` muestra el uso y termina con estado `2`; no inicia APT ni modifica el sistema.

### Guion breve para el vídeo del apartado 4

1. Ejecuta el script como cuenta normal y señala la identidad que muestra `id`.
2. Compara los permisos del archivo y el directorio con `stat`; lee las ternas propietario/grupo/otros.
3. Muestra la escritura rechazada en el archivo `400` y la creación rechazada en el directorio `500`.
4. Explica por qué `w` del directorio se refiere a sus entradas y por qué el laboratorio no cambia permisos de archivos externos.
5. Cierra recordando que antes de usar `sudo` hay que identificar qué objeto y qué permiso causaron el fallo.

**Criterio de comprobación:** deben verse las dos denegaciones esperadas, la salida de permisos y la limpieza automática. Si la sesión es `root`, graba el vídeo desde una cuenta normal para que se produzcan las denegaciones.
