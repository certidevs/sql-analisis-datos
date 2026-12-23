# Ordenar con ORDER BY y LIMIT

`consultas.sql`: Lo que sale sin ORDER BY; Ordenar por margen; Empates en el décimo puesto; Textos al ordenar: mayúsculas, tildes y espacios; Por qué el alias sirve en ORDER BY

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 02-select-filtros-orden/03-ordenar-resultados/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
