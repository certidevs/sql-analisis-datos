-- Práctica 1: Resumir ventas (solución)
-- Módulo Funciones, agregación y grupos. Curso SQL de CertiDevs.
--
-- Contar, sumar y calcular medias sobre la tabla ventas, agrupando por canal y por categoría.
--
-- Compruébala con:
--
--     uv run python practicas/practica_1.py practicas/soluciones/practica_1_resuelta.sql

-- PREGUNTA 1: Cuántas filas hay en ventas y cuánto suman sus importes.
SELECT count(*), round(sum(importe), 2) FROM ventas;

-- PREGUNTA 2: El importe vendido en cada canal, de menor a mayor.
SELECT canal, round(sum(importe), 2) AS importe FROM ventas GROUP BY canal ORDER BY importe;

-- PREGUNTA 3: La media del importe por categoría, por categoría alfabética.
SELECT categoria, round(avg(importe), 2) AS media FROM ventas GROUP BY categoria ORDER BY categoria;

