-- Práctica 1: Escribir una relación uno a muchos (solución)
-- Módulo 06-relaciones-entre-tablas. Curso SQL de CertiDevs.
--
-- Crear dos tablas unidas por una clave foránea y comprobar que la base no deja pedir un cliente que no existe. Las preguntas van en orden.
--
-- Escribe cada consulta debajo de su marca y compruébala:
--
--     uv run python practicas/practica_1.py
--
-- El comprobador ejecuta tus consultas contra los CSV de datos/ y falla hasta
-- que todas las preguntas estén resueltas. Las preguntas van en orden: algunas
-- usan lo que creaste en la anterior. La solución está en
-- soluciones/practica_1_resuelta.sql.

-- PREGUNTA 1: Crea la tabla clientes_demo con cliente_id INTEGER PRIMARY KEY y nombre VARCHAR(50), e inserta tres clientes con id 1, 2 y 3.
CREATE TABLE clientes_demo (
    cliente_id INTEGER PRIMARY KEY,
    nombre VARCHAR(50)
);
INSERT INTO clientes_demo VALUES (1, 'Ana'), (2, 'Luis'), (3, 'Marta');

-- PREGUNTA 2: Crea la tabla pedidos_demo con pedido_id INTEGER PRIMARY KEY, cliente_id INTEGER NOT NULL y una clave foránea de cliente_id contra clientes_demo, e inserta dos pedidos de los clientes 1 y 2.
CREATE TABLE pedidos_demo (
    pedido_id INTEGER PRIMARY KEY,
    cliente_id INTEGER NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES clientes_demo(cliente_id)
);
INSERT INTO pedidos_demo VALUES (1, 1), (2, 2);

-- PREGUNTA 3: Intenta insertar un pedido del cliente 99: la base debe rechazarlo porque no existe.
INSERT INTO pedidos_demo VALUES (3, 99);
