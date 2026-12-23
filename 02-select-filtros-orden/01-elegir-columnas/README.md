# Elegir columnas con SELECT

`consultas.sql`: Pedir solo las columnas que necesitas; Elegir columnas y calcular el margen; Un alias que sí se reutiliza; Cuando escribes mal un nombre; Qué valores existen: DISTINCT

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 02-select-filtros-orden/01-elegir-columnas/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
