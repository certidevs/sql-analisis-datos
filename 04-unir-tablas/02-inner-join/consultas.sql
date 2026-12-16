-- Unir dos tablas con INNER JOIN: unir-tablas
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 04-unir-tablas/02-inner-join/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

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

-- La lección ejecuta esta consulta a propósito sabiendo que falla,
-- para ver el error. Aquí va comentada para que el fichero se ejecute
-- entero:
-- SELECT l.linea_id, precio, p.coste
-- FROM lineas AS l
-- JOIN productos AS p ON p.producto_id = l.producto_id;

SELECT count(*) AS filas
FROM lineas, productos;
