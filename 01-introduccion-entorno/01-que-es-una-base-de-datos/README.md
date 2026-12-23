# De la hoja de cálculo a la base de datos

`consultas.sql`: Una pregunta y cinco tablas; Filas, columnas y la columna que las une; Ventas por canal, leída en voz alta; El error que no avisa

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 01-introduccion-entorno/01-que-es-una-base-de-datos/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
