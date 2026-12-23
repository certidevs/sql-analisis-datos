-- Práctica 2: Textos y huecos (solución)
-- Módulo SELECT, filtros y clasificación. Curso SQL de CertiDevs.
--
-- Buscar con LIKE en los nombres, filtrar la exportación sin limpiar con FROM 'datos/exportacion_pedidos.csv' y contar con IS NULL.
--
-- Compruébala con:
--
--     uv run python practicas/practica_2.py practicas/soluciones/practica_2_resuelta.sql

-- PREGUNTA 1: Cuántos clientes tienen un nombre que empieza por A.
SELECT count(*) FROM clientes WHERE nombre LIKE 'A%';

-- PREGUNTA 2: Cuántas filas de la exportación son de la web.
SELECT count(*) FROM 'datos/exportacion_pedidos.csv' WHERE canal = 'Web';

-- PREGUNTA 3: Cuántos clientes no tienen fecha de alta.
SELECT count(*) FROM clientes WHERE fecha_alta IS NULL;

