# Cuando el total sale de más

`consultas.sql`: las consultas de la lección (Por qué una unión repite filas; Caso 1: contar pedidos después de unir líneas; Caso 2: la media de las opiniones; Caso 3: contar clientes después de dos uniones).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 04-unir-tablas/04-totales-duplicados/consultas.sql
```

La explicación paso a paso está en la lección del curso.
