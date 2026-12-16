# Contar, sumar y calcular medias

`consultas.sql`: las consultas de la lección (Contar filas y contar pedidos; Sumar importes y calcular medias; Dividir entre pedidos, no entre filas; Media y mediana; Filtrar antes de sumar).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 03-agrupar-resumir/01-agregaciones/consultas.sql
```

La explicación paso a paso está en la lección del curso.
