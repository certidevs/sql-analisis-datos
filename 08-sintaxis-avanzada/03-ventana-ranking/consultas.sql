-- El mejor de cada grupo con ventanas
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 08-sintaxis-avanzada/03-ventana-ranking/consultas.sql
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


-- Ventas por producto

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


-- Empates y posiciones

SELECT producto, round(precio / 50) * 50 AS precio_redondo,
    row_number() OVER (ORDER BY round(precio / 50) * 50 DESC, producto) AS fila,
    rank() OVER (ORDER BY round(precio / 50) * 50 DESC) AS puesto,
    dense_rank() OVER (ORDER BY round(precio / 50) * 50 DESC) AS puesto_sin_saltos
FROM productos
WHERE categoria = 'Calzado'
ORDER BY precio_redondo DESC, producto;


-- Filtrar una ventana con WHERE falla

-- La lección ejecuta esta consulta sabiendo que falla, para ver
-- el error. Aquí va comentada para que el fichero se ejecute entero:

-- SELECT categoria, producto
-- FROM productos
-- WHERE row_number() OVER (PARTITION BY categoria ORDER BY precio DESC) <= 3;

-- Tres productos por categoría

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


-- La parte de cada producto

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


-- Otras funciones de ventana
-- facturacion es la consulta del apartado anterior; aquí se repite para que
-- el fichero se pueda ejecutar entero.

WITH facturacion AS (
    SELECT pr.categoria, pr.producto,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM lineas AS l
    JOIN productos AS pr ON pr.producto_id = l.producto_id
    JOIN pedidos AS p ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY pr.categoria, pr.producto
)
SELECT categoria, producto, importe,
    ntile(4) OVER (PARTITION BY categoria ORDER BY importe DESC) AS cuartil,
    lag(importe) OVER (PARTITION BY categoria ORDER BY producto) AS anterior
FROM facturacion;

