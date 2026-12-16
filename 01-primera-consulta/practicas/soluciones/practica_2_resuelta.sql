-- Práctica 2: Mirar las tablas (solución)
-- Módulo Tu primera consulta. Curso SQL para análisis de datos (CertiDevs).
--
-- Elegir columnas y pedir las primeras filas de cada tabla, sin ordenar ni filtrar todavía.
--
-- Compruébala con:
--
--     uv run python practicas/practica_2.py soluciones/practica_2_resuelta.sql

-- PREGUNTA 1: Las cinco primeras filas de pedidos: pedido, cliente y canal.
SELECT pedido_id, cliente_id, canal FROM pedidos LIMIT 5;

-- PREGUNTA 2: Cuántas filas tiene la tabla lineas.
SELECT count(*) FROM lineas;

-- PREGUNTA 3: La fecha, el canal y el estado del primer pedido.
SELECT fecha, canal, estado FROM pedidos LIMIT 1;

