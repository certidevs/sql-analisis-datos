# Otros motores

Esta lección lleva tu SQL a PostgreSQL con Docker, que no forma parte del
repositorio: aquí no hay contenedores. La carpeta trae dos cosas:

- `consultas_duckdb.sql`: las tres consultas de la lección, ejecutables en
  DuckDB desde la raíz del repositorio (en DuckDB el mes se escribe con
  `strftime(fecha, '%Y-%m')`, no con `to_char`).
- `postgresql/`: los ficheros tal cual se usan en la lección del curso, con
  Docker y `psql`. No se ejecutan en la comprobación automática porque necesitan
  un PostgreSQL arrancado.

```bash
duckdb -batch < 06-entregar-resultados/04-otros-motores/consultas_duckdb.sql
```

La explicación paso a paso está en la lección del curso.