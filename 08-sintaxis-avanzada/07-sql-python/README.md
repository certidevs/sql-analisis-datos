# SQL desde Python y ficheros Parquet

`consultas_python.ipynb`: el cuaderno de la lección (El resultado como tabla;
Consultar sin cargar; Valores con parámetros; Guardar en Parquet; Dibujar el
resultado), sin ejecutar y con las rutas adaptadas a este repositorio.

Se abre en VS Code con el entorno del proyecto, o se comprueba entero desde la
raíz del repositorio:

```bash
uv run jupyter nbconvert --to notebook --execute --stdout 08-sintaxis-avanzada/07-sql-python/consultas_python.ipynb > /dev/null
```

El cuaderno crea las tablas en memoria desde los CSV de `datos/` y guarda
`ventas.csv` y `ventas.parquet` en su carpeta: esos ficheros los deja fuera
`.gitignore`. La explicación paso a paso está en la lección del curso.
