# Claves y relaciones entre tablas

`consultas.sql`: Seguir un pedido por las cinco tablas; Comprobar las claves con SQL; El error típico: la ciudad no está en pedidos; Cuando una relación es muchos a muchos

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 06-relaciones-entre-tablas/01-claves-relaciones/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
