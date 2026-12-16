-- Cuando falta el dato, NULL: filtrar-ordenar
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 02-filtrar-ordenar/04-valores-nulos/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

SELECT count(*) AS filas, count(Ciudad) AS con_ciudad
FROM 'datos/exportacion_pedidos.csv';

SELECT count(*)
FROM 'datos/exportacion_pedidos.csv'
WHERE Ciudad = NULL;

SELECT count(*)
FROM 'datos/exportacion_pedidos.csv'
WHERE Ciudad IS NULL;

SELECT count(*)
FROM 'datos/exportacion_pedidos.csv'
WHERE lower(trim(Ciudad)) = 'madrid';

SELECT count(*)
FROM 'datos/exportacion_pedidos.csv'
WHERE lower(trim(Ciudad)) <> 'madrid';

SELECT count(*)
FROM 'datos/exportacion_pedidos.csv';

SELECT canal, Producto, COALESCE(Ciudad, 'Sin ciudad') AS ciudad
FROM 'datos/exportacion_pedidos.csv'
WHERE Ciudad IS NULL
LIMIT 5;

SELECT 10 + NULL AS total;

SELECT avg(x) AS media
FROM (VALUES (10), (NULL), (20)) AS t(x);
