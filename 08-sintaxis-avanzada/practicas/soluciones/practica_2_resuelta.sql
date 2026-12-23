-- Práctica 2: Guardar resultados (solución)
-- Módulo Sintaxis avanzada. Curso SQL de CertiDevs.
--
-- Guardar consultas como tabla o como vista con nombre, y comprobar que se pueden volver a leer.
--
-- Compruébala con:
--
--     uv run python practicas/practica_2.py practicas/soluciones/practica_2_resuelta.sql

-- PREGUNTA 1: Crear la tabla pedidos_2025 con los pedidos de 2025 y devolver cuántos filas tiene.
CREATE OR REPLACE TABLE pedidos_2025 AS SELECT * FROM pedidos WHERE fecha >= DATE '2025-01-01'; SELECT count(*) FROM pedidos_2025;

-- PREGUNTA 2: Crear la vista pedidos_canal con pedido, canal y estado de los pedidos y devolver cuántas filas de la web hay.
CREATE OR REPLACE VIEW pedidos_canal AS SELECT pedido_id, canal, estado FROM pedidos; SELECT count(*) FROM pedidos_canal WHERE canal = 'Web';

-- PREGUNTA 3: Sustituir la vista por otra que solo traiga los entregados y devolver cuántas filas tiene.
CREATE OR REPLACE VIEW pedidos_canal AS SELECT pedido_id, canal, estado FROM pedidos WHERE estado = 'Entregado'; SELECT count(*) FROM pedidos_canal;

