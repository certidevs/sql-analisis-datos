-- Práctica 1: Añadir, corregir y borrar (solución)
-- Módulo 03-dml-crud. Curso SQL de CertiDevs.
--
-- Escribir y deshacer cambios en la tabla productos con INSERT, UPDATE y DELETE. Cada pregunta deja la tabla lista para la siguiente.
--
-- Escribe cada consulta debajo de su marca y compruébala:
--
--     uv run python practicas/practica_1.py
--
-- El comprobador ejecuta tus consultas contra los CSV de datos/ y falla hasta
-- que todas las preguntas estén resueltas. Las preguntas van en orden: algunas
-- usan lo que creaste en la anterior. La solución está en
-- soluciones/practica_1_resuelta.sql.

-- PREGUNTA 1: Inserta un producto nuevo en productos: producto_id 9101, producto 'Pértiga Zafanty', categoria 'Acampada', precio 39.90 y coste 18.50.
INSERT INTO productos VALUES (9101, 'Pértiga Zafanty', 'Acampada', 39.90, 18.50);

-- PREGUNTA 2: Sube un 10 % el precio de ese producto y déjalo con dos decimales.
UPDATE productos SET precio = round(precio * 1.10, 2) WHERE producto_id = 9101;

-- PREGUNTA 3: Borra ese producto: no debe quedar ninguna fila con producto_id 9101.
DELETE FROM productos WHERE producto_id = 9101;
