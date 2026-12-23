# Conocer una tabla que no es tuya

`consultas.sql`: Cinco consultas de rutina; Unas filas de la tabla de líneas; Una fila por pedido; Lo que no cuadra: las líneas; Fechas y un resumen de cada columna

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 01-introduccion-entorno/03-conocer-una-tabla/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
