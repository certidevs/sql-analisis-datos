-- Acumulados y comparación con el mes anterior
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 08-sintaxis-avanzada/04-ventana-evolucion/consultas.sql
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


-- Una fila por mes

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


-- El mes y el año anteriores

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


-- La variación en porcentaje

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


-- Sumar desde el comienzo del año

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


-- La media de los últimos tres meses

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


-- El mes que falta no avisa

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

