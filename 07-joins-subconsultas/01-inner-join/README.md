# Unir dos tablas con INNER JOIN

`consultas.sql`: ¿Cuánto ganamos con cada categoría?; Unir dos tablas con JOIN y ON; Contar las filas después de cada unión; Margen por categoría; Error típico: una columna en dos tablas; Error típico grave: la unión sin condición

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 07-joins-subconsultas/01-inner-join/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
