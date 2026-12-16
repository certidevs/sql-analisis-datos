# SQL desde Python y ficheros Parquet

`consultas_python.ipynb`: el código de la lección: consultar DuckDB desde
Python, pasar valores con parámetros, guardar el resultado en CSV y Parquet y
dibujar las ventas por canal.

En el curso el cuaderno abre una base `brujula.duckdb` ya creada. Aquí la base
se crea en memoria con los CSV de `datos/`, así que las consultas son las
mismas. El cuaderno escribe `ventas.csv` y `ventas.parquet` en su carpeta.

Ábrelo en VS Code con el entorno del proyecto (*Select Kernel*) y ejecuta las
celdas en orden, o compruébalo sin abrirlo:

```bash
uv run jupyter nbconvert --to notebook --execute --stdout 06-entregar-resultados/03-sql-python/consultas_python.ipynb > /dev/null
```

La explicación paso a paso está en la lección del curso.