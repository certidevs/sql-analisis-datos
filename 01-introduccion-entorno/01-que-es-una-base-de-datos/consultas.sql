-- De la hoja de cálculo a la base de datos
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 01-introduccion-entorno/01-que-es-una-base-de-datos/consultas.sql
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


-- Filas, columnas y la columna que las une

SELECT * FROM pedidos LIMIT 5;

SELECT * FROM clientes LIMIT 5;


-- Ventas por canal, leída en voz alta

SELECT
    pedidos.canal,
    count(DISTINCT pedidos.pedido_id) AS pedidos,
    round(sum(lineas.unidades * lineas.precio * (1 - lineas.descuento)), 2) AS importe
FROM lineas
JOIN pedidos ON pedidos.pedido_id = lineas.pedido_id
WHERE pedidos.estado = 'Entregado'
GROUP BY pedidos.canal
ORDER BY importe DESC;


-- El error que no avisa

SELECT
    pedidos.canal,
    count(DISTINCT pedidos.pedido_id) AS pedidos,
    round(sum(lineas.unidades * lineas.precio * (1 - lineas.descuento)), 2) AS importe
FROM lineas
JOIN pedidos ON pedidos.pedido_id = lineas.pedido_id
GROUP BY pedidos.canal
ORDER BY importe DESC;

