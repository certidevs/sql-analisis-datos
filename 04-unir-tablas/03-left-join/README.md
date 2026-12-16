# Lo que falta, con LEFT JOIN

`consultas.sql`: las consultas de la lección (LEFT JOIN conserva la tabla de la izquierda; La condición en WHERE borra clientes; Quién nunca ha comprado; Porcentaje de compra por captación).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 04-unir-tablas/03-left-join/consultas.sql
```

La explicación paso a paso está en la lección del curso.
