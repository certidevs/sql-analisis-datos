# Buscar textos con LIKE e ILIKE

`consultas.sql`: las consultas de la lección (La categoría no siempre dice el nombre; Buscar un patrón con LIKE; Mayúsculas: ILIKE; Medidas en litros con _; y 2 secciones más).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 02-filtrar-ordenar/02-buscar-textos/consultas.sql
```

La explicación paso a paso está en la lección del curso.
