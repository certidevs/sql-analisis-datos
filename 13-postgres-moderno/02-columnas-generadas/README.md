# Columnas generadas con GENERATED ALWAYS AS

`consultas.sql`: Definición básica; Restricciones de la expresión; tsvector para full-text search; Indexar columnas generadas; Modificación del esquema

Son consultas de PostgreSQL. Arranca el contenedor del `compose.yaml` y
ejecútalas desde la raíz del repositorio:

```bash
docker compose up -d postgres
psql -h localhost -p 5433 -U certidevs -d curso_sql -f 13-postgres-moderno/02-columnas-generadas/consultas.sql
```

La explicación de cada consulta está en la lección del curso.
