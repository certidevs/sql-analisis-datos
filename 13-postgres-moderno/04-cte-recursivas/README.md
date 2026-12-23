# CTE recursivas: jerarquías y grafos

`consultas.sql`: Anatomía de una CTE recursiva; Árbol jerárquico con ruta ordenable; Detección de ciclos; Bill of Materials con cantidades acumuladas; Limitar la profundidad

Son consultas de PostgreSQL. Arranca el contenedor del `compose.yaml` y
ejecútalas desde la raíz del repositorio:

```bash
docker compose up -d postgres
psql -h localhost -p 5433 -U certidevs -d curso_sql -f 13-postgres-moderno/04-cte-recursivas/consultas.sql
```

La explicación de cada consulta está en la lección del curso.
