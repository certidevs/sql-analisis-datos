-- Apilar resultados con UNION ALL
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 07-joins-subconsultas/04-union-all/consultas.sql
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


-- Apilar filas con UNION ALL

SELECT '2024' AS periodo,
       count(DISTINCT pe.pedido_id) AS pedidos,
       round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS ventas
FROM pedidos AS pe
JOIN lineas AS l ON l.pedido_id = pe.pedido_id
WHERE pe.estado = 'Entregado' AND EXTRACT(YEAR FROM pe.fecha) = 2024
UNION ALL
SELECT '2025',
       count(DISTINCT pe.pedido_id),
       round(sum(l.unidades * l.precio * (1 - l.descuento)), 2)
FROM pedidos AS pe
JOIN lineas AS l ON l.pedido_id = pe.pedido_id
WHERE pe.estado = 'Entregado' AND EXTRACT(YEAR FROM pe.fecha) = 2025
UNION ALL
SELECT 'Total',
       count(DISTINCT pe.pedido_id),
       round(sum(l.unidades * l.precio * (1 - l.descuento)), 2)
FROM pedidos AS pe
JOIN lineas AS l ON l.pedido_id = pe.pedido_id
WHERE pe.estado = 'Entregado'
ORDER BY periodo;


-- Las columnas se emparejan por posición

SELECT '2024' AS periodo,
       count(DISTINCT pe.pedido_id) AS pedidos,
       round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS ventas
FROM pedidos AS pe
JOIN lineas AS l ON l.pedido_id = pe.pedido_id
WHERE pe.estado = 'Entregado' AND EXTRACT(YEAR FROM pe.fecha) = 2024
UNION ALL
SELECT '2025',
       round(sum(l.unidades * l.precio * (1 - l.descuento)), 2),
       count(DISTINCT pe.pedido_id)
FROM pedidos AS pe
JOIN lineas AS l ON l.pedido_id = pe.pedido_id
WHERE pe.estado = 'Entregado' AND EXTRACT(YEAR FROM pe.fecha) = 2025;


-- Emparejar por nombre con BY NAME

SELECT '2024' AS periodo,
       count(DISTINCT pe.pedido_id) AS pedidos,
       round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS ventas
FROM pedidos AS pe
JOIN lineas AS l ON l.pedido_id = pe.pedido_id
WHERE pe.estado = 'Entregado' AND EXTRACT(YEAR FROM pe.fecha) = 2024
UNION ALL BY NAME
SELECT '2025' AS periodo,
       round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS ventas,
       count(DISTINCT pe.pedido_id) AS pedidos
FROM pedidos AS pe
JOIN lineas AS l ON l.pedido_id = pe.pedido_id
WHERE pe.estado = 'Entregado' AND EXTRACT(YEAR FROM pe.fecha) = 2025;


-- UNION quita las filas repetidas

SELECT canal FROM pedidos
UNION
SELECT canal FROM pedidos;


-- Comparar dos listas de clientes

SELECT cliente_id FROM pedidos
WHERE EXTRACT(YEAR FROM fecha) = 2024 AND estado = 'Entregado'
EXCEPT
SELECT cliente_id FROM pedidos
WHERE EXTRACT(YEAR FROM fecha) = 2025 AND estado = 'Entregado'
ORDER BY cliente_id
LIMIT 5;

