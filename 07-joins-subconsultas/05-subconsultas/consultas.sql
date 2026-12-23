-- Una consulta dentro de otra: subconsultas
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 07-joins-subconsultas/05-subconsultas/consultas.sql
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


-- Primero, el importe de cada pedido

SELECT p.pedido_id, round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS importe
FROM pedidos AS p
JOIN lineas AS l ON p.pedido_id = l.pedido_id
WHERE p.estado = 'Entregado'
GROUP BY p.pedido_id
ORDER BY p.pedido_id
LIMIT 5;


-- Una tabla dentro de FROM

SELECT count(*) AS pedidos, round(avg(importe), 2) AS media
FROM (
    SELECT p.pedido_id, sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY p.pedido_id
) AS importes;


-- Comparar con un solo valor

SELECT pedido_id, round(importe, 2) AS importe
FROM (
    SELECT p.pedido_id, sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY p.pedido_id
) AS pedidos_importe
WHERE importe > (
    SELECT avg(importe)
    FROM (
        SELECT p2.pedido_id, sum(l2.unidades * l2.precio * (1 - l2.descuento)) AS importe
        FROM pedidos AS p2
        JOIN lineas AS l2 ON p2.pedido_id = l2.pedido_id
        WHERE p2.estado = 'Entregado'
        GROUP BY p2.pedido_id
    ) AS importes
)
ORDER BY pedido_id
LIMIT 5;

SELECT count(*) AS pedidos_sobre_la_media
FROM (
    SELECT p.pedido_id, sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY p.pedido_id
) AS pedidos_importe
WHERE importe > (
    SELECT avg(importe)
    FROM (
        SELECT p2.pedido_id, sum(l2.unidades * l2.precio * (1 - l2.descuento)) AS importe
        FROM pedidos AS p2
        JOIN lineas AS l2 ON p2.pedido_id = l2.pedido_id
        WHERE p2.estado = 'Entregado'
        GROUP BY p2.pedido_id
    ) AS importes
);


-- Una lista y el error de varias filas

SELECT count(*) AS clientes_compran
FROM clientes
WHERE cliente_id IN (
    SELECT cliente_id
    FROM pedidos
    WHERE estado = 'Entregado'
);

-- La lección ejecuta esta consulta sabiendo que falla, para ver
-- el error. Aquí va comentada para que el fichero se ejecute entero:

-- SELECT count(*)
-- FROM clientes
-- WHERE cliente_id = (
--     SELECT cliente_id
--     FROM pedidos
--     WHERE estado = 'Entregado'
-- );

-- Clientes sin compras y el hueco NULL

SELECT count(*) AS clientes_sin_compra
FROM clientes AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM pedidos AS p
    WHERE p.cliente_id = c.cliente_id AND p.estado = 'Entregado'
);

SELECT count(*) AS clientes_sin_compra
FROM clientes
WHERE cliente_id NOT IN (
    SELECT cliente_id
    FROM pedidos
    WHERE estado = 'Entregado'
    UNION ALL
    SELECT NULL
);


-- Correlacionadas y comparaciones con ANY y ALL

-- La columna del catálogo en Brújula se llama producto, no nombre.
SELECT producto
FROM productos
WHERE precio > ANY (
    SELECT precio FROM productos WHERE categoria = 'Acampada'
);


-- Subconsultas en SELECT y en cambios de datos

SELECT nombre, (
    SELECT count(*) FROM pedidos
    WHERE pedidos.cliente_id = clientes.cliente_id
) AS pedidos
FROM clientes;

DELETE FROM pedidos
WHERE pedido_id IN (
    SELECT pedido_id FROM pedidos WHERE estado = 'Cancelado'
);

