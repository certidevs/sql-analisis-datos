# Cuando el total sale de más

`consultas.sql`: El informe dice 13.109 pedidos; Por qué una unión repite filas; Caso 1: contar pedidos después de unir líneas; Caso 2: la media de las opiniones; Caso 3: contar clientes después de dos uniones; Rutina de tres comprobaciones

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 07-joins-subconsultas/03-totales-duplicados/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
