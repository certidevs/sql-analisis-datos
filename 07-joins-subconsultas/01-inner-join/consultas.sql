-- Unir dos tablas con INNER JOIN
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 07-joins-subconsultas/01-inner-join/consultas.sql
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


-- Unir dos tablas con JOIN y ON

SELECT
    l.pedido_id,
    p.producto,
    l.unidades,
    l.precio,
    p.coste
FROM lineas AS l
JOIN productos AS p ON p.producto_id = l.producto_id
ORDER BY l.linea_id
LIMIT 5;


-- Contar las filas después de cada unión

SELECT count(*) AS lineas
FROM lineas AS l
JOIN productos AS p ON p.producto_id = l.producto_id;

SELECT count(*) AS lineas
FROM lineas AS l
JOIN productos AS p ON p.producto_id = l.producto_id
JOIN pedidos AS pe ON pe.pedido_id = l.pedido_id;

SELECT count(*) AS lineas
FROM lineas AS l
JOIN productos AS p ON p.producto_id = l.producto_id
JOIN pedidos AS pe ON pe.pedido_id = l.pedido_id
WHERE pe.estado = 'Entregado';


-- Margen por categoría

SELECT
    p.categoria,
    count(*) AS lineas,
    round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS importe,
    round(sum(l.unidades * (l.precio * (1 - l.descuento) - p.coste)), 2) AS margen
FROM lineas AS l
JOIN productos AS p ON p.producto_id = l.producto_id
JOIN pedidos AS pe ON pe.pedido_id = l.pedido_id
WHERE pe.estado = 'Entregado'
GROUP BY p.categoria
ORDER BY margen DESC;

SELECT round(sum(l.unidades * (l.precio * (1 - l.descuento) - p.coste)), 2) AS margen_total
FROM lineas AS l
JOIN productos AS p ON p.producto_id = l.producto_id
JOIN pedidos AS pe ON pe.pedido_id = l.pedido_id
WHERE pe.estado = 'Entregado';


-- Error típico: una columna en dos tablas

-- La lección ejecuta esta consulta sabiendo que falla, para ver
-- el error. Aquí va comentada para que el fichero se ejecute entero:

-- SELECT l.linea_id, precio, p.coste
-- FROM lineas AS l
-- JOIN productos AS p ON p.producto_id = l.producto_id;

-- Error típico grave: la unión sin condición

SELECT count(*) AS filas
FROM lineas, productos;

