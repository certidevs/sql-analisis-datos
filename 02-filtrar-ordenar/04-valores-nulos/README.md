# Cuando falta el dato, NULL

`consultas.sql`: las consultas de la lección (Cuántas filas no tienen ciudad; Por qué = NULL no encuentra nada; Un filtro que pierde filas sin avisar; Poner un texto con COALESCE; NULL en sumas y medias).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 02-filtrar-ordenar/04-valores-nulos/consultas.sql
```

La explicación paso a paso está en la lección del curso.
