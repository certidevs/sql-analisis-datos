# Clientes que repiten

`consultas.sql`: las consultas de la lección (Numerar las compras observadas; Cuántos días pasan; Dar el mismo margen a todos; Comparar canales de captación; Cohortes de alta).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 05-preguntas-varios-pasos/05-clientes-repiten/consultas.sql
```

La explicación paso a paso está en la lección del curso.
