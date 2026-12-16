# Acumulados y comparación con el mes anterior

`consultas.sql`: las consultas de la lección (Una fila por mes; El mes y el año anteriores; La variación en porcentaje; Sumar desde el comienzo del año; y 2 secciones más).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 05-preguntas-varios-pasos/04-ventana-evolucion/consultas.sql
```

La explicación paso a paso está en la lección del curso.
