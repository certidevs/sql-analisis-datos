-- Ordenar con ORDER BY y LIMIT
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 02-select-filtros-orden/03-ordenar-resultados/consultas.sql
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


-- Lo que sale sin ORDER BY

SELECT producto, round(precio - coste, 2) AS margen
FROM productos
LIMIT 10;


-- Ordenar por margen

SELECT producto, round(precio - coste, 2) AS margen
FROM productos
ORDER BY margen DESC
LIMIT 10;


-- Empates en el décimo puesto

SELECT producto, round(precio - coste) AS margen
FROM productos
ORDER BY margen DESC
LIMIT 10;

SELECT producto, round(precio - coste) AS margen
FROM productos
ORDER BY margen DESC, producto
LIMIT 10;


-- Textos al ordenar: mayúsculas, tildes y espacios

SELECT DISTINCT Ciudad
FROM 'datos/exportacion_pedidos.csv'
WHERE Ciudad ILIKE '%barcelona%'
ORDER BY Ciudad;

SELECT DISTINCT lower(trim(Ciudad)) AS ciudad
FROM 'datos/exportacion_pedidos.csv'
ORDER BY ciudad
LIMIT 3;


-- Por qué el alias sirve en ORDER BY

SELECT producto, round(precio - coste, 2) AS margen
FROM productos
WHERE margen > 100;

