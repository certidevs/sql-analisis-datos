-- Una consulta dentro de otra: preguntas-varios-pasos
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 05-preguntas-varios-pasos/01-subconsultas/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

SELECT p.pedido_id, round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS importe
FROM pedidos AS p
JOIN lineas AS l ON p.pedido_id = l.pedido_id
WHERE p.estado = 'Entregado'
GROUP BY p.pedido_id
ORDER BY p.pedido_id
LIMIT 5;

SELECT count(*) AS pedidos, round(avg(importe), 2) AS media
FROM (
    SELECT p.pedido_id, sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY p.pedido_id
) AS importes;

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

SELECT count(*) AS clientes_compran
FROM clientes
WHERE cliente_id IN (
    SELECT cliente_id
    FROM pedidos
    WHERE estado = 'Entregado'
);

-- La lección ejecuta esta consulta a propósito sabiendo que falla,
-- para ver el error. Aquí va comentada para que el fichero se ejecute
-- entero:
-- SELECT count(*)
-- FROM clientes
-- WHERE cliente_id = (
--     SELECT cliente_id
--     FROM pedidos
--     WHERE estado = 'Entregado'
-- );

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
