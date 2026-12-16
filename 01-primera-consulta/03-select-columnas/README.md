# Elegir columnas con SELECT

`consultas.sql`: las consultas de la lección (Pedir solo las columnas que necesitas; Elegir columnas y calcular el margen; Un alias que sí se reutiliza; Cuando escribes mal un nombre; Qué valores existen: DISTINCT).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 01-primera-consulta/03-select-columnas/consultas.sql
```

La explicación paso a paso está en la lección del curso.
