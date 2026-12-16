-- Práctica 1: Unir pedidos y clientes (solución)
-- Módulo Unir tablas. Curso SQL para análisis de datos (CertiDevs).
--
-- Unir pedidos con clientes y contar por ciudad y por captación. Una venta es un pedido entregado.
--
-- Compruébala con:
--
--     uv run python practicas/practica_1.py soluciones/practica_1_resuelta.sql

-- PREGUNTA 1: Los cinco clientes con más pedidos entregados: id y número de pedidos.
SELECT p.cliente_id, count(*) AS pedidos FROM pedidos AS p WHERE p.estado = 'Entregado' GROUP BY p.cliente_id ORDER BY pedidos DESC LIMIT 5;

-- PREGUNTA 2: Cuántos pedidos cancelados hay por captación de cliente, de la que más cancela a la que menos.
SELECT c.captacion, count(*) AS cancelados FROM pedidos AS p JOIN clientes AS c ON c.cliente_id = p.cliente_id WHERE p.estado = 'Cancelado' GROUP BY c.captacion ORDER BY cancelados DESC;

-- PREGUNTA 3: Cuántos clientes no han hecho ningún pedido.
SELECT count(*) FROM clientes AS c LEFT JOIN pedidos AS p ON p.cliente_id = c.cliente_id WHERE p.pedido_id IS NULL;

