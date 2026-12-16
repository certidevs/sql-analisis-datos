-- Práctica 1: Tus primeras cuentas (solución)
-- Módulo Tu primera consulta. Curso SQL para análisis de datos (CertiDevs).
--
-- Mirar las tablas de Brújula con SELECT y count(*), y pedir pocas filas con LIMIT. Todo con las tablas que crea el fichero al principio: clientes, productos, pedidos, lineas y opiniones.
--
-- Compruébala con:
--
--     uv run python practicas/practica_1.py soluciones/practica_1_resuelta.sql

-- PREGUNTA 1: Cuántos clientes tiene la tabla clientes.
SELECT count(*) FROM clientes;

-- PREGUNTA 2: Las tres primeras filas de productos: id, nombre y precio.
SELECT producto_id, producto, precio FROM productos LIMIT 3;

-- PREGUNTA 3: Cuántas opiniones hay en la tabla opiniones.
SELECT count(*) FROM opiniones;

