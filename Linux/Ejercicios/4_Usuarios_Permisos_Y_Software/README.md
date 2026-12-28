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
