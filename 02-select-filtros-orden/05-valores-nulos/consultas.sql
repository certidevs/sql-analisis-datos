-- Cuando falta el dato, NULL
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 02-select-filtros-orden/05-valores-nulos/consultas.sql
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


-- Cuántas filas no tienen ciudad

SELECT count(*) AS filas, count(Ciudad) AS con_ciudad
FROM 'datos/exportacion_pedidos.csv';


-- Por qué = NULL no encuentra nada

SELECT count(*)
FROM 'datos/exportacion_pedidos.csv'
WHERE Ciudad = NULL;

SELECT count(*)
FROM 'datos/exportacion_pedidos.csv'
WHERE Ciudad IS NULL;


-- Un filtro que pierde filas sin avisar

SELECT count(*)
FROM 'datos/exportacion_pedidos.csv'
WHERE lower(trim(Ciudad)) = 'madrid';

SELECT count(*)
FROM 'datos/exportacion_pedidos.csv'
WHERE lower(trim(Ciudad)) <> 'madrid';

SELECT count(*)
FROM 'datos/exportacion_pedidos.csv';


-- Poner un texto con COALESCE

SELECT canal, Producto, COALESCE(Ciudad, 'Sin ciudad') AS ciudad
FROM 'datos/exportacion_pedidos.csv'
WHERE Ciudad IS NULL
LIMIT 5;


-- NULL en sumas y medias

SELECT 10 + NULL AS total;

SELECT avg(x) AS media
FROM (VALUES (10), (NULL), (20)) AS t(x);

