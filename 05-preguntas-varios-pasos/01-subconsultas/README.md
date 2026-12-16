# Una consulta dentro de otra

`consultas.sql`: las consultas de la lección (Primero, el importe de cada pedido; Una tabla dentro de FROM; Comparar con un solo valor; Una lista y el error de varias filas; Clientes sin compras y el hueco NULL).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 05-preguntas-varios-pasos/01-subconsultas/consultas.sql
```

La explicación paso a paso está en la lección del curso.
