# Agrupar con GROUP BY

`consultas.sql`: las consultas de la lección (Una fila por categoría; Agrupar por dos columnas; Comprobar que los grupos suman el total; El error: una columna fuera del GROUP BY).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 03-agrupar-resumir/02-group-by/consultas.sql
```

La explicación paso a paso está en la lección del curso.
