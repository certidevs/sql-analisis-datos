# Apilar resultados con UNION ALL

`consultas.sql`: las consultas de la lección (Apilar filas con UNION ALL; Las columnas se emparejan por posición; Emparejar por nombre con BY NAME; UNION quita las filas repetidas; Comparar dos listas de clientes).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 04-unir-tablas/05-union-resultados/consultas.sql
```

La explicación paso a paso está en la lección del curso.
