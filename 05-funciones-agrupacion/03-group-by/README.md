# Agrupar con GROUP BY

`consultas.sql`: Una fila por categoría; Agrupar por dos columnas; Comprobar que los grupos suman el total; El error: una columna fuera del GROUP BY

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 05-funciones-agrupacion/03-group-by/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
