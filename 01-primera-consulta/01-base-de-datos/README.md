# De la hoja de cálculo a la base de datos

`consultas.sql`: las consultas de la lección (Filas, columnas y la columna que las une; Ventas por canal, leída en voz alta; El error que no avisa).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 01-primera-consulta/01-base-de-datos/consultas.sql
```

La explicación paso a paso está en la lección del curso.
