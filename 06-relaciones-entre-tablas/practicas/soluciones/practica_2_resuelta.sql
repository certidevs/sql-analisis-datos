-- Práctica 2: Leer la relación con una unión (solución)
-- Módulo 06-relaciones-entre-tablas. Curso SQL de CertiDevs.
--
-- Contar y agrupar usando las tablas de Brújula: pedidos, clientes y líneas. Cada pregunta se contesta con una consulta.
--
-- Escribe cada consulta debajo de su marca y compruébala:
--
--     uv run python practicas/practica_2.py
--
-- El comprobador ejecuta tus consultas contra los CSV de datos/ y falla hasta
-- que todas las preguntas estén resueltas. Las preguntas van en orden: algunas
-- usan lo que creaste en la anterior. La solución está en
-- soluciones/practica_2_resuelta.sql.

-- PREGUNTA 1: Los cinco clientes con más pedidos: cliente_id y número de pedidos, de mayor a menor.
SELECT cliente_id, count(*) AS pedidos
FROM pedidos
GROUP BY cliente_id
ORDER BY pedidos DESC, cliente_id
LIMIT 5;

-- PREGUNTA 2: Cuántos pedidos no tienen ninguna línea: un solo número.
SELECT count(*)
FROM pedidos p
WHERE NOT EXISTS (SELECT 1 FROM lineas l WHERE l.pedido_id = p.pedido_id);

-- PREGUNTA 3: El importe medio de línea por ciudad de cliente, solo de las ciudades con más de 50 líneas: ciudad e importe medio con dos decimales, de mayor a menor.
SELECT c.ciudad, round(avg(l.precio * l.unidades * (1 - l.descuento)), 2) AS importe_medio
FROM lineas l
JOIN pedidos p ON p.pedido_id = l.pedido_id
JOIN clientes c ON c.cliente_id = p.cliente_id
GROUP BY c.ciudad
HAVING count(*) > 50
ORDER BY importe_medio DESC;
