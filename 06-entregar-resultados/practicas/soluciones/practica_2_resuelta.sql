-- Práctica 2: La exportación, sin limpiar todavía (solución)
-- Módulo Entregar resultados. Curso SQL para análisis de datos (CertiDevs).
--
-- Contar y agrupar la exportación sin limpiar, con sus columnas entre comillas dobles. Se lee con FROM 'datos/exportacion_pedidos.csv'.
--
-- Compruébala con:
--
--     uv run python practicas/practica_2.py soluciones/practica_2_resuelta.sql

-- PREGUNTA 1: Cuántas filas tiene la exportación.
SELECT count(*) FROM 'datos/exportacion_pedidos.csv';

-- PREGUNTA 2: Cuántas filas hay por ciudad en las tres ciudades con más filas: ciudad y número de filas.
SELECT "Ciudad", count(*) AS filas FROM 'datos/exportacion_pedidos.csv' GROUP BY "Ciudad" ORDER BY filas DESC LIMIT 3;

-- PREGUNTA 3: Cuántas filas traen un importe mayor que 100 (la columna se lee como texto: conviértela con TRY_CAST).
SELECT count(*) FROM 'datos/exportacion_pedidos.csv' WHERE TRY_CAST(replace("Importe (EUR)", ' €', '') AS DOUBLE) > 100;

