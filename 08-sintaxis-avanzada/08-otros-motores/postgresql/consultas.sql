-- Tu SQL en PostgreSQL y en la nube
-- Curso SQL de CertiDevs.
--
-- Las consultas de la lección, en PostgreSQL. El fichero crea las tablas
-- pedidos y lineas desde los CSV de datos/ con \copy, que las lee de tu
-- ordenador, así que se ejecuta entero. Con el contenedor del compose.yaml
-- arrancado, desde la raíz del repositorio:
--
--     docker compose up -d postgres
--     psql -h localhost -p 5433 -U certidevs -d curso_sql \
--       -f 08-sintaxis-avanzada/08-otros-motores/postgresql/consultas.sql
--
-- En el curso los ficheros se copian desde /brujula/datos, dentro del
-- contenedor; aquí se leen de datos/, que es donde los baja
-- datos/descargar.py.

-- La misma consulta en PostgreSQL

CREATE TABLE pedidos (
    pedido_id integer PRIMARY KEY,
    cliente_id integer,
    fecha timestamp,
    canal text,
    estado text
);

CREATE TABLE lineas (
    linea_id integer PRIMARY KEY,
    pedido_id integer,
    producto_id integer,
    unidades integer,
    precio numeric(10, 2),
    descuento numeric(4, 2)
);

\copy pedidos FROM 'datos/pedidos.csv' WITH (FORMAT csv, HEADER)
\copy lineas FROM 'datos/lineas_pedido.csv' WITH (FORMAT csv, HEADER)

-- La consulta de siempre, sin cambios: en PostgreSQL sale igual que en DuckDB.
SELECT
    p.canal,
    count(DISTINCT p.pedido_id) AS pedidos,
    round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS importe
FROM pedidos AS p
JOIN lineas AS l ON l.pedido_id = p.pedido_id
WHERE p.estado = 'Entregado'
GROUP BY p.canal
ORDER BY importe DESC;

-- GROUP BY ALL no existe en PostgreSQL: hay que repetir la columna.

SELECT
    p.canal,
    round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS importe
FROM pedidos AS p
JOIN lineas AS l ON l.pedido_id = p.pedido_id
WHERE p.estado = 'Entregado'
GROUP BY p.canal
ORDER BY importe DESC;

-- QUALIFY no existe en PostgreSQL: el primer pedido de cada canal, con una CTE.

WITH numerada AS (
    SELECT
        pedido_id,
        canal,
        fecha,
        row_number() OVER (PARTITION BY canal ORDER BY fecha) AS orden
    FROM pedidos
)
SELECT canal, pedido_id, fecha
FROM numerada
WHERE orden = 1
ORDER BY canal;

-- Fechas: cada motor da formato a su manera. En PostgreSQL, to_char.

SELECT to_char(fecha, 'YYYY-MM') AS mes, count(*) AS pedidos
FROM pedidos
WHERE fecha >= DATE '2025-01-01' AND fecha < DATE '2025-03-01'
GROUP BY mes
ORDER BY mes;
