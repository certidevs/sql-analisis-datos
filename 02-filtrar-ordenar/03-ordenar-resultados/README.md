# Ordenar con ORDER BY y LIMIT

`consultas.sql`: las consultas de la lección (Lo que sale sin ORDER BY; Ordenar por margen; Empates en el décimo puesto; Textos al ordenar: mayúsculas, tildes y espacios; Por qué el alias sirve en ORDER BY).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 02-filtrar-ordenar/03-ordenar-resultados/consultas.sql
```

La explicación paso a paso está en la lección del curso.
