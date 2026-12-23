# Ventas por año, mes y día de la semana

`consultas.sql`: Ventas por año y mes; Un mes sin año mezcla dos años; Comparar 2024 y 2025 mes a mes; Qué día de la semana compran; Comprobar hasta qué día llegan los datos

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 05-funciones-agrupacion/01-funciones-fecha/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
