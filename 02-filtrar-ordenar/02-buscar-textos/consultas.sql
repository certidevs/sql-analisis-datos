-- Buscar textos con LIKE e ILIKE: filtrar-ordenar
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 02-filtrar-ordenar/02-buscar-textos/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

SELECT producto, categoria
FROM productos
WHERE categoria = 'Mochilas';

SELECT producto
FROM productos
WHERE producto LIKE 'Mochila%';

SELECT count(*)
FROM productos
WHERE producto LIKE '%mochila%';

SELECT count(*)
FROM productos
WHERE producto ILIKE '%mochila%';

SELECT count(*)
FROM productos
WHERE producto LIKE 'Mochila Peñalara _ L';

SELECT count(*)
FROM productos
WHERE producto LIKE 'Mochila Peñalara __ L';

SELECT producto, replace(producto, ' L', ' litros') AS medida
FROM productos
WHERE producto ILIKE '% l';

SELECT count(*)
FROM productos
WHERE categoria ILIKE 'electronica';

SELECT count(*)
FROM productos
WHERE strip_accents(categoria) ILIKE 'electronica';

SELECT DISTINCT '[' || Ciudad || ']' AS ciudad, length(Ciudad) AS caracteres
FROM 'datos/exportacion_pedidos.csv'
WHERE Ciudad ILIKE '%valencia%';

SELECT count(DISTINCT Ciudad)
FROM 'datos/exportacion_pedidos.csv';

SELECT count(DISTINCT lower(trim(Ciudad)))
FROM 'datos/exportacion_pedidos.csv';

SELECT count(*)
FROM 'datos/exportacion_pedidos.csv'
WHERE strip_accents(Ciudad) ILIKE 'malaga';
