# Funciones ventana, segundo nivel

`consultas.sql`: El frame GROUPS frente a ROWS; La cláusula EXCLUDE; IGNORE NULLS en LAG y LEAD; Percentiles continuos y discretos; Agregaciones con WITHIN GROUP; Cohortes con detección de huecos

Son consultas de PostgreSQL. Arranca el contenedor del `compose.yaml` y
ejecútalas desde la raíz del repositorio:

```bash
docker compose up -d postgres
psql -h localhost -p 5433 -U certidevs -d curso_sql -f 13-postgres-moderno/03-ventana-avanzadas/consultas.sql
```

La explicación de cada consulta está en la lección del curso.
