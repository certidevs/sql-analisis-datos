# Arrays, unnest y WITH ORDINALITY

`consultas.sql`: Declaración y construcción; Operadores fundamentales; Indexación GIN; unnest: del array a las filas; WITH ORDINALITY; Modificación de elementos; Arrays multidimensionales

Son consultas de PostgreSQL. Arranca el contenedor del `compose.yaml` y
ejecútalas desde la raíz del repositorio:

```bash
docker compose up -d postgres
psql -h localhost -p 5433 -U certidevs -d curso_sql -f 13-postgres-moderno/06-arrays/consultas.sql
```

La explicación de cada consulta está en la lección del curso.
