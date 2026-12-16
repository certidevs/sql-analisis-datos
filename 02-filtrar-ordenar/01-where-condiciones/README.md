# Filtrar filas con WHERE

`consultas.sql`: las consultas de la lección (Contar antes de filtrar; Quedarse con las filas de una condición; Un texto va entre comillas simples; Dos condiciones con AND y OR; y 3 secciones más).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 02-filtrar-ordenar/01-where-condiciones/consultas.sql
```

La explicación paso a paso está en la lección del curso.
