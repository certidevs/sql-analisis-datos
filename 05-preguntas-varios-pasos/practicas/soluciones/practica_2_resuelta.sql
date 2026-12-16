-- Práctica 2: Ventanas para rankear y comparar (solución)
-- Módulo Preguntas de varios pasos. Curso SQL para análisis de datos (CertiDevs).
--
-- Usar row_number y lag para elegir el mejor de cada grupo y comparar cada mes con el anterior.
--
-- Compruébala con:
--
--     uv run python practicas/practica_2.py soluciones/practica_2_resuelta.sql

-- PREGUNTA 1: Los dos productos que más venden de cada categoría, por importe. Como tabla: categoría, producto e importe.
WITH ventas_categoria AS (SELECT categoria, producto, sum(importe) AS total FROM ventas GROUP BY categoria, producto), rankeada AS (SELECT categoria, producto, round(total, 2) AS total, row_number() OVER (PARTITION BY categoria ORDER BY total DESC) AS puesto FROM ventas_categoria) SELECT categoria, producto, total FROM rankeada WHERE puesto <= 2 ORDER BY categoria, puesto;

-- PREGUNTA 2: Cuántos meses de 2025 vendieron menos que el mes anterior.
WITH mensual AS (SELECT strftime(fecha, '%Y-%m') AS mes, sum(importe) AS importe FROM ventas WHERE fecha >= DATE '2025-01-01' GROUP BY mes), comparada AS (SELECT mes, importe, lag(importe) OVER (ORDER BY mes) AS anterior FROM mensual) SELECT count(*) AS meses_a_baja FROM comparada WHERE importe < anterior;

-- PREGUNTA 3: El producto que más veces aparece vendido en 2024.
SELECT producto, count(*) AS veces FROM ventas WHERE fecha < DATE '2025-01-01' GROUP BY producto ORDER BY veces DESC LIMIT 1;

