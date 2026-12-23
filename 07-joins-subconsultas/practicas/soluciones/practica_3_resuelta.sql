-- Práctica 3: Preguntas por pasos (solución)
-- Módulo JOIN y subconsultas. Curso SQL de CertiDevs.
--
-- Resolver en varios pasos con subconsultas y CTE: primero una cifra intermedia, después la respuesta.
--
-- Compruébala con:
--
--     uv run python practicas/practica_3.py practicas/soluciones/practica_3_resuelta.sql

-- PREGUNTA 1: Cuántos productos del catálogo cuestan más que el precio medio del catálogo.
SELECT count(*) FROM productos WHERE precio > (SELECT avg(precio) FROM productos);

-- PREGUNTA 2: Con una CTE de pedidos entregados, el importe medio por pedido de cada canal, de mayor a menor.
WITH entregados AS (SELECT p.canal, l.unidades * l.precio * (1 - l.descuento) AS importe, p.pedido_id FROM pedidos AS p JOIN lineas AS l ON l.pedido_id = p.pedido_id WHERE p.estado = 'Entregado') SELECT canal, round(sum(importe) / count(DISTINCT pedido_id), 2) AS media FROM entregados GROUP BY canal ORDER BY media DESC;

-- PREGUNTA 3: Con una CTE de importes por categoría, las categorías que vendieron menos de 100000.
WITH totales AS (SELECT categoria, sum(importe) AS total FROM ventas GROUP BY categoria) SELECT categoria, round(total, 2) AS total FROM totales WHERE total < 100000 ORDER BY total;

