-- Lo que falta, con LEFT JOIN: unir-tablas
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 04-unir-tablas/03-left-join/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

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

SELECT count(DISTINCT c.cliente_id) AS clientes
FROM clientes AS c
LEFT JOIN pedidos AS pe ON pe.cliente_id = c.cliente_id
WHERE pe.estado = 'Entregado';

SELECT count(DISTINCT c.cliente_id) AS clientes
FROM clientes AS c
LEFT JOIN pedidos AS pe ON pe.cliente_id = c.cliente_id AND pe.estado = 'Entregado';

SELECT count(*) AS nunca_compran
FROM clientes AS c
LEFT JOIN pedidos AS pe ON pe.cliente_id = c.cliente_id AND pe.estado = 'Entregado'
WHERE pe.pedido_id IS NULL;

SELECT
    c.captacion,
    count(DISTINCT c.cliente_id) AS clientes,
    count(DISTINCT pe.cliente_id) AS compradores,
    round(100.0 * count(DISTINCT pe.cliente_id) / count(DISTINCT c.cliente_id), 1) AS pct
FROM clientes AS c
LEFT JOIN pedidos AS pe ON pe.cliente_id = c.cliente_id AND pe.estado = 'Entregado'
GROUP BY c.captacion
ORDER BY pct DESC;
