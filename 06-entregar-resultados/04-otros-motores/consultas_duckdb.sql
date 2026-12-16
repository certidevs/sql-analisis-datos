-- Otros motores: las consultas de la lección en DuckDB.
--
-- En el curso estas mismas consultas se ejecutan en un PostgreSQL arrancado con
-- Docker; los ficheros de ahí están en postgresql/. Aquí se ejecutan en DuckDB,
-- que entiende las tres, con una diferencia: el mes de una fecha se escribe con
-- strftime(fecha, '%Y-%m'), no con to_char(fecha, 'YYYY-MM').
--
-- Ejecuta este fichero desde la raíz del repositorio:
--
--     duckdb -batch < 06-entregar-resultados/04-otros-motores/consultas_duckdb.sql

CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';

-- La consulta de siempre: ventas entregadas por canal. En PostgreSQL sale igual.
SELECT
    p.canal,
    count(DISTINCT p.pedido_id) AS pedidos,
    round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS importe
FROM pedidos AS p
JOIN lineas AS l ON l.pedido_id = p.pedido_id
WHERE p.estado = 'Entregado'
GROUP BY p.canal
ORDER BY importe DESC;

-- El primer pedido de cada canal, con un CTE. En PostgreSQL es la forma de
-- evitar QUALIFY, que ahí no existe.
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

-- Pedidos de enero y febrero de 2025 por mes. En PostgreSQL se escribe con
-- to_char(fecha, 'YYYY-MM'); en DuckDB, con strftime y su formato.
SELECT strftime(fecha, '%Y-%m') AS mes, count(*) AS pedidos
FROM pedidos
WHERE fecha >= DATE '2025-01-01' AND fecha < DATE '2025-03-01'
GROUP BY mes
ORDER BY mes;