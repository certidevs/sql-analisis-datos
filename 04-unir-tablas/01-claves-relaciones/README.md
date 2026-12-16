# Claves y relaciones entre tablas

`consultas.sql`: las consultas de la lección (Seguir un pedido por las cinco tablas; Comprobar las claves con SQL; El error típico: la ciudad no está en pedidos).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 04-unir-tablas/01-claves-relaciones/consultas.sql
```

La explicación paso a paso está en la lección del curso.
