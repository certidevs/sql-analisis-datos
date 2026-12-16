-- Ordenar con ORDER BY y LIMIT: filtrar-ordenar
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 02-filtrar-ordenar/03-ordenar-resultados/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

SELECT producto, round(precio - coste, 2) AS margen
FROM productos
LIMIT 10;

SELECT producto, round(precio - coste, 2) AS margen
FROM productos
ORDER BY margen DESC
LIMIT 10;

SELECT producto, round(precio - coste) AS margen
FROM productos
ORDER BY margen DESC
LIMIT 10;

SELECT producto, round(precio - coste) AS margen
FROM productos
ORDER BY margen DESC, producto
LIMIT 10;

SELECT DISTINCT Ciudad
FROM 'datos/exportacion_pedidos.csv'
WHERE Ciudad ILIKE '%barcelona%'
ORDER BY Ciudad;

SELECT DISTINCT lower(trim(Ciudad)) AS ciudad
FROM 'datos/exportacion_pedidos.csv'
ORDER BY ciudad
LIMIT 3;

SELECT producto, round(precio - coste, 2) AS margen
FROM productos
WHERE margen > 100;
