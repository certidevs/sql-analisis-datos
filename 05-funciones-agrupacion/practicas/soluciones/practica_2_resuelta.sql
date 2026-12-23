-- Práctica 2: Grupos y porcentajes (solución)
-- Módulo Funciones, agregación y grupos. Curso SQL de CertiDevs.
--
-- Filtrar grupos con HAVING, clasificar con CASE y sacar el importe por mes con strftime.
--
-- Compruébala con:
--
--     uv run python practicas/practica_2.py practicas/soluciones/practica_2_resuelta.sql

-- PREGUNTA 1: Las categorías que vendieron más de 150000, con su total, de mayor a menor.
SELECT categoria, round(sum(importe), 2) AS total FROM ventas GROUP BY categoria HAVING sum(importe) > 150000 ORDER BY total DESC;

-- PREGUNTA 2: Qué porcentaje de las filas de ventas lleva descuento, en por ciento con dos decimales.
SELECT round(100.0 * sum(CASE WHEN descuento > 0 THEN 1 ELSE 0 END) / count(*), 2) AS con_descuento FROM ventas;

-- PREGUNTA 3: El mes de 2025 con más importe vendido.
SELECT strftime(fecha, '%Y-%m') AS mes, round(sum(importe), 2) AS importe FROM ventas WHERE fecha >= DATE '2025-01-01' GROUP BY mes ORDER BY importe DESC LIMIT 1;

