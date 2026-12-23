-- Práctica 2: Cambiar sin tocar lo que no debe (solución)
-- Módulo 03-dml-crud. Curso SQL de CertiDevs.
--
-- Actualizar y borrar con una condición que no pase de la fila que quieres. Si el WHERE sobra o falta, el comprobador lo ve.
--
-- Escribe cada consulta debajo de su marca y compruébala:
--
--     uv run python practicas/practica_2.py
--
-- El comprobador ejecuta tus consultas contra los CSV de datos/ y falla hasta
-- que todas las preguntas estén resueltas. Las preguntas van en orden: algunas
-- usan lo que creaste en la anterior. La solución está en
-- soluciones/practica_2_resuelta.sql.

-- PREGUNTA 1: Cuántos pedidos hay entregados en el canal Tienda: un solo número.
SELECT count(*) FROM pedidos WHERE estado = 'Entregado' AND canal = 'Tienda';

-- PREGUNTA 2: Cambia a 'Cancelado' los pedidos entregados de la app del día 2025-06-15, ni uno más.
UPDATE pedidos SET estado = 'Cancelado' WHERE estado = 'Entregado' AND canal = 'App' AND fecha >= '2025-06-15' AND fecha < '2025-06-16';

-- PREGUNTA 3: Borra del catálogo los productos sin coste. Si no hay ninguno, la consulta no borra nada.
DELETE FROM productos WHERE coste IS NULL;
