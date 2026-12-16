# El mejor de cada grupo con ventanas

`consultas.sql`: las consultas de la lección (Ventas por producto; Empates y posiciones; Filtrar una ventana con WHERE falla; Tres productos por categoría; La parte de cada producto).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 05-preguntas-varios-pasos/03-ventana-ranking/consultas.sql
```

La explicación paso a paso está en la lección del curso.
