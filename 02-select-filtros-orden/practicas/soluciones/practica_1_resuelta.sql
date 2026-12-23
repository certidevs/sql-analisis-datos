-- Práctica 1: Filtrar pedidos (solución)
-- Módulo SELECT, filtros y clasificación. Curso SQL de CertiDevs.
--
-- Contar y elegir pedidos con condiciones sobre las columnas estado y canal, y ordenar por fecha.
--
-- Compruébala con:
--
--     uv run python practicas/practica_1.py practicas/soluciones/practica_1_resuelta.sql

-- PREGUNTA 1: Cuántos pedidos hay entregados.
SELECT count(*) FROM pedidos WHERE estado = 'Entregado';

-- PREGUNTA 2: Cuántos pedidos de la app se cancelaron.
SELECT count(*) FROM pedidos WHERE canal = 'App' AND estado = 'Cancelado';

-- PREGUNTA 3: Los cinco pedidos más recientes: pedido y fecha.
SELECT pedido_id, fecha FROM pedidos ORDER BY fecha DESC LIMIT 5;

