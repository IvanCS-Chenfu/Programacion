# Apartado 2 — Sistema de archivos y operaciones con archivos

## 2.1. Árbol y rutas

Desde esta carpeta, ejecuta la demostración con Bash:

```bash
bash 1_rutas_absolutas_y_relativas.sh
```

El script crea un árbol pequeño bajo una carpeta temporal, muestra cómo leer el mismo archivo mediante una ruta relativa y otra absoluta y elimina el laboratorio al terminar. No toca archivos personales ni requiere `sudo`.

La figura [1_arbol_y_rutas.svg](../../Figuras/2_Sistema_De_Archivos_Y_Operaciones_Con_Archivos/1_arbol_y_rutas.svg) muestra el árbol y dos formas de llegar al archivo de ejemplo. También señala un punto de montaje de manera conceptual: no se crea ni se monta un sistema de archivos.

## 2.2. Crear, leer, mover y borrar

Ejecuta el laboratorio desde esta carpeta:

```bash
bash 2_operaciones_en_laboratorio.sh
```

Requiere Bash, las utilidades GNU empleadas y `cmp` (paquete `diffutils` en Ubuntu). La práctica crea un borrador, lo lee, reemplaza su contenido de prueba, hace una copia que compara con el original, mueve y renombra la copia y borra solo ese archivo temporal. También intenta leer una ruta inexistente para que puedas reconocer el diagnóstico sin detener la práctica. El laboratorio se elimina al salir.

`less` es interactivo y por eso no se ejecuta dentro del script. Si está instalado, puedes probarlo para leer esta guía:

```bash
less README.md
```

Pulsa `q` para salir.

## 2.3. Patrones, enlaces y metadatos

Ejecuta la demostración:

```bash
bash 3_patrones_enlaces_y_metadatos.sh
```

El script fija las opciones de globbing para que el resultado sea predecible, muestra qué nombres coinciden con `*.txt`, crea un enlace simbólico y uno duro, compara los metadatos y comprueba su comportamiento al retirar el nombre original. Todo ocurre en un laboratorio temporal que se elimina al salir.

La figura [3_patrones_enlaces_y_metadatos.svg](../../Figuras/2_Sistema_De_Archivos_Y_Operaciones_Con_Archivos/3_patrones_enlaces_y_metadatos.svg) contrapone la expansión de nombres con las dos relaciones de enlace y señala los metadatos mostrados por `stat`.

El [guion del vídeo integrado](guion_video_apartado_2.md) enlaza las prácticas 2.1–2.3; la grabación queda pendiente.
