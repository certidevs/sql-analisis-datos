# Cuando falta el dato, NULL

`consultas.sql`: Cuántas filas no tienen ciudad; Por qué = NULL no encuentra nada; Un filtro que pierde filas sin avisar; Poner un texto con COALESCE; NULL en sumas y medias; Qué haces con un dato que falta

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 02-select-filtros-orden/05-valores-nulos/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
