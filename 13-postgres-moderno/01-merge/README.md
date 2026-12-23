# Sincronizar tablas con MERGE

`consultas.sql`: Sintaxis general; Caso práctico: sincronizar productos; Borrar filas desde MERGE; WHEN NOT MATCHED BY SOURCE; RETURNING para auditar el resultado; Diferencias frente a INSERT ON CONFLICT

Son consultas de PostgreSQL. Arranca el contenedor del `compose.yaml` y
ejecútalas desde la raíz del repositorio:

```bash
docker compose up -d postgres
psql -h localhost -p 5433 -U certidevs -d curso_sql -f 13-postgres-moderno/01-merge/consultas.sql
```

La explicación de cada consulta está en la lección del curso.
