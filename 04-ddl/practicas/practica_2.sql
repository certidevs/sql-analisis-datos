-- Práctica 2: Claves y reglas al crear la tabla
-- Módulo 04-ddl. Curso SQL de CertiDevs.
--
-- Crear una tabla con su clave primaria y una regla CHECK, y ver cómo la base rechaza lo que no cumple. La última pregunta debe fallar a propósito.
--
-- Escribe cada consulta debajo de su marca y compruébala:
--
--     uv run python practicas/practica_2.py
--
-- El comprobador ejecuta tus consultas contra los CSV de datos/ y falla hasta
-- que todas las preguntas estén resueltas. Las preguntas van en orden: algunas
-- usan lo que creaste en la anterior. La solución está en
-- soluciones/practica_2_resuelta.sql.

-- PREGUNTA 1: Crea la tabla categorias con id INTEGER PRIMARY KEY y nombre VARCHAR(50) NOT NULL, e inserta dos filas: (1, 'Calzado') y (2, 'Ropa').
-- Tu consulta aquí.

-- PREGUNTA 2: Crea la tabla precios con producto_id INTEGER PRIMARY KEY y precio DECIMAL(10,2) NOT NULL, con una regla CHECK que no acepte precios negativos.
-- Tu consulta aquí.

-- PREGUNTA 3: Intenta meter en precios el producto 101 con precio -5.00: la base debe rechazarlo.
-- Tu consulta aquí.
