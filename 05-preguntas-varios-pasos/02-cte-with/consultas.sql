-- Consultas por pasos con WITH: preguntas-varios-pasos
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 05-preguntas-varios-pasos/02-cte-with/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

SELECT c.ciudad, count(*) AS pedidos, round(avg(i.importe), 2) AS media
FROM (
    SELECT p.cliente_id, p.pedido_id,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY p.cliente_id, p.pedido_id
) AS i
JOIN clientes AS c ON c.cliente_id = i.cliente_id
WHERE i.cliente_id IN (
    SELECT cliente_id
    FROM pedidos
    WHERE estado = 'Entregado'
    GROUP BY cliente_id
    HAVING count(*) > 1
)
GROUP BY c.ciudad
ORDER BY c.ciudad;

WITH importes AS (
    SELECT p.cliente_id, p.pedido_id,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY p.cliente_id, p.pedido_id
), compradores AS (
    SELECT cliente_id, count(*) AS pedidos
    FROM importes
    GROUP BY cliente_id
    HAVING count(*) > 1
), frecuentes AS (
    SELECT i.cliente_id, i.pedido_id, i.importe
    FROM importes AS i
    JOIN compradores AS b ON i.cliente_id = b.cliente_id
)
SELECT c.ciudad, count(*) AS pedidos, round(avg(f.importe), 2) AS media
FROM frecuentes AS f
JOIN clientes AS c ON c.cliente_id = f.cliente_id
GROUP BY c.ciudad
ORDER BY c.ciudad;

WITH importes AS (
    SELECT p.cliente_id, p.pedido_id,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY p.cliente_id, p.pedido_id
), compradores AS (
    SELECT cliente_id, count(*) AS pedidos
    FROM importes
    GROUP BY cliente_id
    HAVING count(*) > 1
), frecuentes AS (
    SELECT i.cliente_id, i.pedido_id, i.importe
    FROM importes AS i
    JOIN compradores AS b ON i.cliente_id = b.cliente_id
)
SELECT count(*) AS pedidos, count(DISTINCT cliente_id) AS clientes
FROM frecuentes;

SELECT c.ciudad, count(*) AS clientes
FROM clientes AS c
JOIN pedidos AS p ON c.cliente_id = p.cliente_id
WHERE p.estado = 'Entregado' AND c.ciudad = 'Madrid'
GROUP BY c.ciudad;

WITH pedidos_ciudad AS (
    SELECT c.ciudad, count(*) AS pedidos
    FROM clientes AS c
    JOIN pedidos AS p ON p.cliente_id = c.cliente_id
    WHERE p.estado = 'Entregado'
    GROUP BY c.ciudad
), clientes_ciudad AS (
    SELECT ciudad, count(*) AS clientes
    FROM clientes
    GROUP BY ciudad
)
SELECT c.ciudad, c.clientes, p.pedidos
FROM clientes_ciudad AS c
JOIN pedidos_ciudad AS p ON c.ciudad = p.ciudad
WHERE c.ciudad = 'Madrid';

CREATE VIEW importes_pedido AS
SELECT p.cliente_id, p.pedido_id,
    sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
FROM pedidos AS p
JOIN lineas AS l ON p.pedido_id = l.pedido_id
WHERE p.estado = 'Entregado'
GROUP BY p.cliente_id, p.pedido_id;
