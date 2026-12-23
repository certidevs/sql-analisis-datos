# Filtrar filas con WHERE

`consultas.sql`: Contar antes de filtrar; Quedarse con las filas de una condición; Un texto va entre comillas simples; Dos condiciones con AND y OR; Una lista de valores con IN; Fechas: el día 30 tiene horas; La respuesta para atención al cliente

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 02-select-filtros-orden/02-filtrar-filas-where/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
