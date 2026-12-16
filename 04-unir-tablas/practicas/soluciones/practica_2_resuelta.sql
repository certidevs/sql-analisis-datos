-- Práctica 2: Duplicados y unión (solución)
-- Módulo Unir tablas. Curso SQL para análisis de datos (CertiDevs).
--
-- Comprobar que las uniones no duplican filas y apilar resultados con UNION ALL.
--
-- Compruébala con:
--
--     uv run python practicas/practica_2.py soluciones/practica_2_resuelta.sql

-- PREGUNTA 1: Al unir lineas con pedidos, cuántas filas salen. Debe ser las mismas que tiene lineas.
SELECT count(*) FROM lineas AS l JOIN pedidos AS p ON p.pedido_id = l.pedido_id;

-- PREGUNTA 2: Cuántos pedidos hay sumando los devueltos y los cancelados con UNION ALL.
SELECT count(*) FROM (SELECT pedido_id FROM pedidos WHERE estado = 'Devuelto' UNION ALL SELECT pedido_id FROM pedidos WHERE estado = 'Cancelado');

-- PREGUNTA 3: Cuántos pedidos con puntuación 5 se entregaron.
SELECT count(*) FROM opiniones AS o JOIN pedidos AS p ON p.pedido_id = o.pedido_id WHERE o.puntuacion = 5 AND p.estado = 'Entregado';

