# Apartado 6 — Red y acceso remoto

## 6.1. Dirección, ruta, DNS y puerto

La comprobación recibe un nombre y un puerto TCP:

```bash
bash 1_comprobar_capas_de_conexion.sh localhost 18765
```

El script resuelve una dirección IPv4 usando NSS (`getent ahostsv4`), pide al kernel la ruta (`ip -4 route get`) y luego intenta abrir TCP con un límite de tres segundos. No cambia la configuración de red ni envía datos de aplicación.

### Servicio local de práctica

En una terminal, inicia un servidor TCP de una conexión ligado solo a loopback:

```bash
python3 -c 'import socket; s=socket.socket(); s.bind(("127.0.0.1", 18765)); s.listen(1); print("Listo en 127.0.0.1:18765", flush=True); c, _ = s.accept(); c.close(); s.close()'
```

En otra terminal, ejecuta el script con `localhost 18765`. La resolución debe producir `127.0.0.1`, la ruta debe ser local y la conexión TCP debe abrirse. El servidor acepta una conexión y termina.

### Comparar fallos

Después de que el servidor termine, repite el comando: la resolución y la ruta deben seguir funcionando, pero la prueba TCP debe fallar con estado **4**. Así se observa que el fallo está en la conexión al puerto, no en la resolución.

Para probar la etapa de resolución, usa un nombre reservado que no debería resolver:

```bash
bash 1_comprobar_capas_de_conexion.sh nombre-inexistente.invalid 18765
```

Debe fallar en la primera etapa con estado **1**. La consulta está limitada a cinco segundos; el resultado sigue dependiendo de la configuración local de resolución. El código **2** indica argumentos inválidos y **3** una ruta IPv4 que no se pudo calcular.

**Límite:** una conexión TCP abierta solo confirma que se completó el establecimiento TCP. No demuestra que el servicio entienda el protocolo esperado ni que responda correctamente.

**Criterio de comprobación:** diferenciar resolución, ruta y conexión TCP mediante la etapa y el mensaje; confirmar que solo la prueba TCP depende de que el servidor de práctica esté activo.
