-- Consultas por pasos con WITH
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 08-sintaxis-avanzada/02-cte-with/consultas.sql
--
-- Los comentarios con texto son los apartados de la lección del curso.

-- Las tablas de Brújula
CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';
CREATE OR REPLACE TABLE exportacion_pedidos AS FROM 'datos/exportacion_pedidos.csv';
CREATE OR REPLACE TABLE ventas_semana AS FROM 'datos/ventas_semana.csv';


-- Leer una consulta anidada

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


-- Un nombre para cada paso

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


-- Mirar un paso intermedio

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


-- El recuento que se multiplica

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


-- Cuándo guardar un paso

CREATE VIEW importes_pedido AS
SELECT p.cliente_id, p.pedido_id,
    sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
FROM pedidos AS p
JOIN lineas AS l ON p.pedido_id = l.pedido_id
WHERE p.estado = 'Entregado'
GROUP BY p.cliente_id, p.pedido_id;


-- Materializar o no una CTE

WITH importes AS MATERIALIZED (
    SELECT p.cliente_id, p.pedido_id,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY p.cliente_id, p.pedido_id
)
SELECT count(*) FROM importes;

