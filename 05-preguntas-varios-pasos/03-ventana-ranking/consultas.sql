-- El mejor de cada grupo con ventanas: preguntas-varios-pasos
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 05-preguntas-varios-pasos/03-ventana-ranking/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

WITH facturacion AS (
    SELECT pr.categoria, pr.producto,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM lineas AS l
    JOIN productos AS pr ON pr.producto_id = l.producto_id
    JOIN pedidos AS p ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY pr.categoria, pr.producto
)
SELECT categoria, producto, round(importe, 2) AS importe
FROM facturacion
WHERE categoria = 'Acampada'
ORDER BY importe DESC;

SELECT producto, round(precio / 50) * 50 AS precio_redondo,
    row_number() OVER (ORDER BY round(precio / 50) * 50 DESC, producto) AS fila,
    rank() OVER (ORDER BY round(precio / 50) * 50 DESC) AS puesto,
    dense_rank() OVER (ORDER BY round(precio / 50) * 50 DESC) AS puesto_sin_saltos
FROM productos
WHERE categoria = 'Calzado'
ORDER BY precio_redondo DESC, producto;

-- La lección ejecuta esta consulta a propósito sabiendo que falla,
-- para ver el error. Aquí va comentada para que el fichero se ejecute
-- entero:
-- SELECT categoria, producto
-- FROM productos
-- WHERE row_number() OVER (PARTITION BY categoria ORDER BY precio DESC) <= 3;

WITH facturacion AS (
    SELECT pr.categoria, pr.producto,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM lineas AS l
    JOIN productos AS pr ON pr.producto_id = l.producto_id
    JOIN pedidos AS p ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY pr.categoria, pr.producto
), posiciones AS (
    SELECT categoria, producto, importe,
        row_number() OVER (PARTITION BY categoria ORDER BY importe DESC, producto) AS puesto
    FROM facturacion
)
SELECT categoria, producto, round(importe, 2) AS importe, puesto
FROM posiciones
WHERE puesto <= 3
ORDER BY categoria, puesto;

WITH facturacion AS (
    SELECT pr.categoria, pr.producto,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM lineas AS l
    JOIN productos AS pr ON pr.producto_id = l.producto_id
    JOIN pedidos AS p ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY pr.categoria, pr.producto
)
SELECT categoria, producto, round(importe, 2) AS importe,
    row_number() OVER (PARTITION BY categoria ORDER BY importe DESC, producto) AS puesto
FROM facturacion
QUALIFY puesto <= 3
ORDER BY categoria, puesto;

WITH facturacion AS (
    SELECT pr.categoria, pr.producto,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM lineas AS l
    JOIN productos AS pr ON pr.producto_id = l.producto_id
    JOIN pedidos AS p ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY pr.categoria, pr.producto
)
SELECT categoria, producto, round(importe, 2) AS importe,
    round(100 * importe / sum(importe) OVER (PARTITION BY categoria), 2) AS porcentaje
FROM facturacion
WHERE categoria = 'Acampada'
ORDER BY importe DESC;
