# Clientes que repiten

`consultas.sql`: Numerar las compras observadas; Cuántos días pasan; Dar el mismo margen a todos; Comparar canales de captación; Cohortes de alta; Qué contestar a atención al cliente

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 08-sintaxis-avanzada/05-clientes-repiten/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
