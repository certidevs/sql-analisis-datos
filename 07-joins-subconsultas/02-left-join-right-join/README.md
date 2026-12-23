# LEFT JOIN y RIGHT JOIN: lo que falta

`consultas.sql`: ¿Cuántos clientes nunca han comprado?; LEFT JOIN conserva la tabla de la izquierda; La condición en WHERE borra clientes; Quién nunca ha comprado; Porcentaje de compra por captación; RIGHT JOIN: conservar la derecha

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 07-joins-subconsultas/02-left-join-right-join/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
