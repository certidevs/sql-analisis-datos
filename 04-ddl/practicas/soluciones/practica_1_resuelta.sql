-- Práctica 1: Crear, ampliar y renombrar una tabla (solución)
-- Módulo 04-ddl. Curso SQL de CertiDevs.
--
-- Definir una tabla nueva con CREATE TABLE, añadirle una columna y renombrarla. Las preguntas van en orden: cada una trabaja sobre la tabla de la anterior.
--
-- Escribe cada consulta debajo de su marca y compruébala:
--
--     uv run python practicas/practica_1.py
--
-- El comprobador ejecuta tus consultas contra los CSV de datos/ y falla hasta
-- que todas las preguntas estén resueltas. Las preguntas van en orden: algunas
-- usan lo que creaste en la anterior. La solución está en
-- soluciones/practica_1_resuelta.sql.

-- PREGUNTA 1: Crea la tabla valoraciones con tres columnas: valoracion_id INTEGER PRIMARY KEY, pedido_id INTEGER NOT NULL y comentario VARCHAR(200).
CREATE TABLE valoraciones (
    valoracion_id INTEGER PRIMARY KEY,
    pedido_id INTEGER NOT NULL,
    comentario VARCHAR(200)
);

-- PREGUNTA 2: Añade a esa tabla la columna puntuacion INTEGER NOT NULL con valor por defecto 3.
ALTER TABLE valoraciones ADD COLUMN puntuacion INTEGER NOT NULL DEFAULT 3;

-- PREGUNTA 3: Renombra la tabla a valoraciones_cerradas.
ALTER TABLE valoraciones RENAME TO valoraciones_cerradas;
