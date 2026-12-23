# Una consulta dentro de otra: subconsultas

`consultas.sql`: Primero, el importe de cada pedido; Una tabla dentro de FROM; Comparar con un solo valor; Una lista y el error de varias filas; Clientes sin compras y el hueco NULL; Correlacionadas y comparaciones con ANY y ALL; Subconsultas en SELECT y en cambios de datos

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 07-joins-subconsultas/05-subconsultas/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
