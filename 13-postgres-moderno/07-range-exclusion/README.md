# Tipos range y restricciones de exclusión

`consultas.sql`: Tipos de rango disponibles; Sintaxis y bordes; Reservas de salas sin solapes; Operadores de rango; Funciones de extracción; Daterange para periodos por días

Son consultas de PostgreSQL. Arranca el contenedor del `compose.yaml` y
ejecútalas desde la raíz del repositorio:

```bash
docker compose up -d postgres
psql -h localhost -p 5433 -U certidevs -d curso_sql -f 13-postgres-moderno/07-range-exclusion/consultas.sql
```

La explicación de cada consulta está en la lección del curso.
