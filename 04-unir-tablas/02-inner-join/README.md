# Unir dos tablas con INNER JOIN

`consultas.sql`: las consultas de la lección (Unir dos tablas con JOIN y ON; Contar las filas después de cada unión; Margen por categoría; Error típico: una columna en dos tablas; Error típico grave: la unión sin condición).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 04-unir-tablas/02-inner-join/consultas.sql
```

La explicación paso a paso está en la lección del curso.
