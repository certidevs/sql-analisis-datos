-- LEFT JOIN y RIGHT JOIN: lo que falta
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 07-joins-subconsultas/02-left-join-right-join/consultas.sql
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


-- LEFT JOIN conserva la tabla de la izquierda

SELECT c.cliente_id, c.ciudad, pe.pedido_id
FROM clientes AS c
LEFT JOIN pedidos AS pe ON pe.cliente_id = c.cliente_id
WHERE pe.pedido_id IS NULL
ORDER BY c.cliente_id
LIMIT 5;

SELECT count(*) AS sin_ningun_pedido
FROM clientes AS c
LEFT JOIN pedidos AS pe ON pe.cliente_id = c.cliente_id
WHERE pe.pedido_id IS NULL;


-- La condición en WHERE borra clientes

SELECT count(DISTINCT c.cliente_id) AS clientes
FROM clientes AS c
LEFT JOIN pedidos AS pe ON pe.cliente_id = c.cliente_id
WHERE pe.estado = 'Entregado';

SELECT count(DISTINCT c.cliente_id) AS clientes
FROM clientes AS c
LEFT JOIN pedidos AS pe ON pe.cliente_id = c.cliente_id AND pe.estado = 'Entregado';


-- Quién nunca ha comprado

SELECT count(*) AS nunca_compran
FROM clientes AS c
LEFT JOIN pedidos AS pe ON pe.cliente_id = c.cliente_id AND pe.estado = 'Entregado'
WHERE pe.pedido_id IS NULL;


-- Porcentaje de compra por captación

SELECT
    c.captacion,
    count(DISTINCT c.cliente_id) AS clientes,
    count(DISTINCT pe.cliente_id) AS compradores,
    round(100.0 * count(DISTINCT pe.cliente_id) / count(DISTINCT c.cliente_id), 1) AS pct
FROM clientes AS c
LEFT JOIN pedidos AS pe ON pe.cliente_id = c.cliente_id AND pe.estado = 'Entregado'
GROUP BY c.captacion
ORDER BY pct DESC;


-- RIGHT JOIN: conservar la derecha

SELECT pe.pedido_id, c.ciudad
FROM clientes AS c
RIGHT JOIN pedidos AS pe ON pe.cliente_id = c.cliente_id;

SELECT pe.pedido_id, c.ciudad
FROM pedidos AS pe
LEFT JOIN clientes AS c ON pe.cliente_id = c.cliente_id;

