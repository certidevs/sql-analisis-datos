# Limpiar una exportación con SQL

`consultas.sql`: Cargar todo como texto; CAST se para, TRY_CAST no; Fechas en dos formatos; Ciudades con espacios y mayúsculas; Convertir cada columna y numerar las repetidas; Dos tablas: limpias y descartadas

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 08-sintaxis-avanzada/06-limpiar-con-sql/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
