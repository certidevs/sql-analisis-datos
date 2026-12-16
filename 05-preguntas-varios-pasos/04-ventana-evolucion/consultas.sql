-- Acumulados y comparación con el mes anterior: preguntas-varios-pasos
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 05-preguntas-varios-pasos/04-ventana-evolucion/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

WITH meses AS (
    SELECT date_trunc('month', p.fecha) AS mes,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY date_trunc('month', p.fecha)
)
SELECT count(*) AS meses, round(sum(importe), 2) AS total
FROM meses;

WITH meses AS (
    SELECT date_trunc('month', p.fecha) AS mes,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY date_trunc('month', p.fecha)
), comparacion AS (
    SELECT mes, importe, lag(importe) OVER (ORDER BY mes) AS anterior,
        lag(importe, 12) OVER (ORDER BY mes) AS anterior_ano
    FROM meses
)
SELECT mes, round(importe, 2) AS importe, round(anterior, 2) AS anterior,
    round(anterior_ano, 2) AS anterior_ano
FROM comparacion
WHERE mes IN (DATE '2024-01-01', DATE '2025-01-01', DATE '2025-12-01')
ORDER BY mes;

WITH meses AS (
    SELECT date_trunc('month', p.fecha) AS mes,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY date_trunc('month', p.fecha)
), comparacion AS (
    SELECT mes, importe, lag(importe) OVER (ORDER BY mes) AS anterior,
        lag(importe, 12) OVER (ORDER BY mes) AS anterior_ano
    FROM meses
)
SELECT mes, round(100 * (importe - anterior) / nullif(anterior, 0), 2) AS cambio_mes,
    round(100 * (importe - anterior_ano) / nullif(anterior_ano, 0), 2) AS cambio_ano
FROM comparacion
WHERE mes IN (DATE '2025-01-01', DATE '2025-12-01')
ORDER BY mes;

WITH meses AS (
    SELECT date_trunc('month', p.fecha) AS mes,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY date_trunc('month', p.fecha)
), calculos AS (
    SELECT mes, importe,
        sum(importe) OVER (PARTITION BY EXTRACT(YEAR FROM mes) ORDER BY mes
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS acumulado
    FROM meses
)
SELECT mes, round(importe, 2) AS importe, round(acumulado, 2) AS acumulado
FROM calculos
WHERE mes IN (DATE '2024-02-01', DATE '2024-12-01', DATE '2025-01-01', DATE '2025-12-01')
ORDER BY mes;

WITH meses AS (
    SELECT date_trunc('month', p.fecha) AS mes,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY date_trunc('month', p.fecha)
), calculos AS (
    SELECT mes, importe,
        avg(importe) OVER (ORDER BY mes ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS media
    FROM meses
)
SELECT mes, round(importe, 2) AS importe, round(media, 2) AS media
FROM calculos
WHERE mes <= DATE '2024-03-01'
ORDER BY mes;

WITH meses AS (
    SELECT date_trunc('month', p.fecha) AS mes,
        sum(l.unidades * l.precio * (1 - l.descuento)) AS importe
    FROM pedidos AS p
    JOIN lineas AS l ON p.pedido_id = l.pedido_id
    WHERE p.estado = 'Entregado'
    GROUP BY date_trunc('month', p.fecha)
), incompleto AS (
    SELECT mes, importe
    FROM meses
    WHERE mes <> DATE '2024-02-01'
), comparacion AS (
    SELECT mes, lag(mes) OVER (ORDER BY mes) AS mes_anterior,
        lag(importe) OVER (ORDER BY mes) AS importe_anterior
    FROM incompleto
)
SELECT mes, mes_anterior, round(importe_anterior, 2) AS importe_anterior
FROM comparacion
WHERE mes = DATE '2024-03-01';
