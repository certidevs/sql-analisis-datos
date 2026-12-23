# Tu SQL en PostgreSQL y en la nube

`postgresql/consultas.sql`: las consultas de la lección en PostgreSQL (La
misma consulta en PostgreSQL; GROUP BY ALL no existe; QUALIFY no existe; Fechas:
cada motor da formato a su manera).

Arranca el contenedor del `compose.yaml` y ejecuta el fichero desde la raíz del
repositorio, con los datos descargados:

```bash
docker compose up -d postgres
psql -h localhost -p 5433 -U certidevs -d curso_sql \
  -f 08-sintaxis-avanzada/08-otros-motores/postgresql/consultas.sql
```

El fichero crea las tablas `pedidos` y `lineas` con `\copy`, que lee de tu
ordenador, así que se ejecuta entero. En el curso los CSV se copian desde
`/brujula/datos`, dentro del contenedor. La explicación paso a paso está en la
lección del curso.
