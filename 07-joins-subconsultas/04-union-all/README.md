# Apilar resultados con UNION ALL

`consultas.sql`: Una tabla con dos años y el total; Apilar filas con UNION ALL; Las columnas se emparejan por posición; Emparejar por nombre con BY NAME; UNION quita las filas repetidas; Comparar dos listas de clientes

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 07-joins-subconsultas/04-union-all/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
