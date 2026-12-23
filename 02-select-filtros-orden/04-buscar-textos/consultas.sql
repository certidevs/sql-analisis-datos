-- Buscar textos con LIKE e ILIKE
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 02-select-filtros-orden/04-buscar-textos/consultas.sql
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


-- La categoría no siempre dice el nombre

SELECT producto, categoria
FROM productos
WHERE categoria = 'Mochilas';


-- Buscar un patrón con LIKE

SELECT producto
FROM productos
WHERE producto LIKE 'Mochila%';


-- Mayúsculas: ILIKE

SELECT count(*)
FROM productos
WHERE producto LIKE '%mochila%';

SELECT count(*)
FROM productos
WHERE producto ILIKE '%mochila%';


-- Medidas en litros con _

SELECT count(*)
FROM productos
WHERE producto LIKE 'Mochila Peñalara _ L';

SELECT count(*)
FROM productos
WHERE producto LIKE 'Mochila Peñalara __ L';

SELECT producto, replace(producto, ' L', ' litros') AS medida
FROM productos
WHERE producto ILIKE '% l';


-- Acentos: strip_accents

SELECT count(*)
FROM productos
WHERE categoria ILIKE 'electronica';

SELECT count(*)
FROM productos
WHERE strip_accents(categoria) ILIKE 'electronica';


-- La exportación sin limpiar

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

