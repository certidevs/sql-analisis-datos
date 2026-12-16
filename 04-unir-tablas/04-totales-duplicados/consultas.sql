-- Cuando el total sale de más: unir-tablas
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 04-unir-tablas/04-totales-duplicados/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

SELECT pe.pedido_id, l.linea_id, l.producto_id
FROM pedidos AS pe
JOIN lineas AS l ON l.pedido_id = pe.pedido_id
WHERE pe.pedido_id = 50027;

SELECT count(*) AS filas, count(DISTINCT pe.pedido_id) AS pedidos
FROM pedidos AS pe
JOIN lineas AS l ON l.pedido_id = pe.pedido_id;

SELECT round(avg(o.puntuacion), 2) AS media
FROM opiniones AS o;

SELECT round(avg(o.puntuacion), 2) AS media
FROM opiniones AS o
JOIN lineas AS l ON l.pedido_id = o.pedido_id;

SELECT count(*) AS filas, count(DISTINCT c.cliente_id) AS clientes
FROM clientes AS c
JOIN pedidos AS pe ON pe.cliente_id = c.cliente_id
JOIN lineas AS l ON l.pedido_id = pe.pedido_id;
