-- Clientes que repiten: preguntas-varios-pasos
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 05-preguntas-varios-pasos/05-clientes-repiten/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

SELECT cliente_id, pedido_id, fecha,
    row_number() OVER (PARTITION BY cliente_id ORDER BY fecha, pedido_id) AS numero
FROM pedidos
WHERE estado = 'Entregado' AND cliente_id = 1
ORDER BY numero
LIMIT 5;

WITH ordenados AS (
    SELECT cliente_id, pedido_id, fecha,
        row_number() OVER (PARTITION BY cliente_id ORDER BY fecha, pedido_id) AS numero
    FROM pedidos
    WHERE estado = 'Entregado'
), primeros AS (
    SELECT cliente_id,
        min(CASE WHEN numero = 1 THEN CAST(fecha AS DATE) END) AS primero,
        min(CASE WHEN numero = 2 THEN CAST(fecha AS DATE) END) AS segundo
    FROM ordenados
    GROUP BY cliente_id
), elegibles AS (
    SELECT c.captacion, p.cliente_id, p.primero, p.segundo,
        date_diff('day', p.primero, p.segundo) AS dias
    FROM primeros AS p
    JOIN clientes AS c ON c.cliente_id = p.cliente_id
    WHERE date_diff('day', p.primero, DATE '2025-12-31') >= 90
)
SELECT cliente_id, primero, segundo, dias
FROM elegibles
WHERE segundo IS NOT NULL
ORDER BY cliente_id
LIMIT 5;

WITH ordenados AS (
    SELECT cliente_id, pedido_id, fecha,
        row_number() OVER (PARTITION BY cliente_id ORDER BY fecha, pedido_id) AS numero
    FROM pedidos
    WHERE estado = 'Entregado'
), primeros AS (
    SELECT cliente_id,
        min(CASE WHEN numero = 1 THEN CAST(fecha AS DATE) END) AS primero,
        min(CASE WHEN numero = 2 THEN CAST(fecha AS DATE) END) AS segundo
    FROM ordenados
    GROUP BY cliente_id
), elegibles AS (
    SELECT c.captacion, p.cliente_id, p.primero, p.segundo,
        date_diff('day', p.primero, p.segundo) AS dias
    FROM primeros AS p
    JOIN clientes AS c ON c.cliente_id = p.cliente_id
    WHERE date_diff('day', p.primero, DATE '2025-12-31') >= 90
)
SELECT count(*) AS clientes,
    count(*) FILTER (WHERE dias <= 90) AS repiten,
    round(100.0 * count(*) FILTER (WHERE dias <= 90) / count(*), 2) AS porcentaje,
    median(dias) FILTER (WHERE dias <= 90) AS mediana_dias
FROM elegibles;

WITH ordenados AS (
    SELECT cliente_id, pedido_id, fecha,
        row_number() OVER (PARTITION BY cliente_id ORDER BY fecha, pedido_id) AS numero
    FROM pedidos
    WHERE estado = 'Entregado'
), primeros AS (
    SELECT cliente_id,
        min(CASE WHEN numero = 1 THEN CAST(fecha AS DATE) END) AS primero,
        min(CASE WHEN numero = 2 THEN CAST(fecha AS DATE) END) AS segundo
    FROM ordenados
    GROUP BY cliente_id
), elegibles AS (
    SELECT c.captacion, p.cliente_id, p.primero, p.segundo,
        date_diff('day', p.primero, p.segundo) AS dias
    FROM primeros AS p
    JOIN clientes AS c ON c.cliente_id = p.cliente_id
    WHERE date_diff('day', p.primero, DATE '2025-12-31') >= 90
)
SELECT captacion, count(*) AS clientes,
    count(*) FILTER (WHERE dias <= 90) AS repiten,
    round(100.0 * count(*) FILTER (WHERE dias <= 90) / count(*), 2) AS porcentaje
FROM elegibles
GROUP BY captacion
ORDER BY captacion;

WITH altas AS (
    SELECT cliente_id, fecha_alta, date_trunc('month', fecha_alta) AS cohorte
    FROM clientes
    WHERE fecha_alta >= DATE '2024-01-01' AND fecha_alta < DATE '2025-10-01'
), compras_90 AS (
    SELECT a.cliente_id
    FROM altas AS a
    WHERE EXISTS (
        SELECT 1
        FROM pedidos AS p
        WHERE p.cliente_id = a.cliente_id AND p.estado = 'Entregado'
            AND date_diff('day', a.fecha_alta, CAST(p.fecha AS DATE)) BETWEEN 0 AND 90
    )
)
SELECT a.cohorte, count(*) AS clientes, count(b.cliente_id) AS compran,
    round(100.0 * count(b.cliente_id) / count(*), 2) AS porcentaje
FROM altas AS a
LEFT JOIN compras_90 AS b ON b.cliente_id = a.cliente_id
GROUP BY a.cohorte
ORDER BY a.cohorte;
