# Buscar textos con LIKE e ILIKE

`consultas.sql`: La categoría no siempre dice el nombre; Buscar un patrón con LIKE; Mayúsculas: ILIKE; Medidas en litros con _; Acentos: strip_accents; La exportación sin limpiar

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 02-select-filtros-orden/04-buscar-textos/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
