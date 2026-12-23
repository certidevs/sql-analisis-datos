# Contar, sumar y calcular medias

`consultas.sql`: Contar filas y contar pedidos; Sumar importes y calcular medias; Dividir entre pedidos, no entre filas; Media y mediana; Filtrar antes de sumar

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 05-funciones-agrupacion/02-agregaciones/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
