# Ventas por mes, trimestre y día

`consultas.sql`: las consultas de la lección (Ventas por año y mes; Un mes sin año mezcla dos años; Comparar 2024 y 2025 mes a mes; Qué día de la semana compran; Comprobar hasta qué día llegan los datos).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 03-agrupar-resumir/05-fechas-periodos/consultas.sql
```

La explicación paso a paso está en la lección del curso.
