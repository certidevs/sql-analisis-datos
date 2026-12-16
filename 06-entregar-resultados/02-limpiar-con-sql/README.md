# Limpiar una exportación con SQL

`consultas.sql`: las consultas de la lección (Cargar todo como texto; CAST se para, TRY_CAST no; Fechas en dos formatos; Ciudades con espacios y mayúsculas; y 2 secciones más).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 06-entregar-resultados/02-limpiar-con-sql/consultas.sql
```

La explicación paso a paso está en la lección del curso.
