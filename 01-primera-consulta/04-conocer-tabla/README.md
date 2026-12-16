# Conocer una tabla que no es tuya

`consultas.sql`: las consultas de la lección (Cinco consultas de rutina; Unas filas de la tabla de líneas; Una fila por pedido; Lo que no cuadra: las líneas; Fechas y un resumen de cada columna).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 01-primera-consulta/04-conocer-tabla/consultas.sql
```

La explicación paso a paso está en la lección del curso.
