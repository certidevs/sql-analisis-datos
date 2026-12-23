-- Arrays, unnest y WITH ORDINALITY
-- Curso SQL de CertiDevs.
--
-- El fichero crea sus tablas al principio, así que se ejecuta solo.
-- Con el contenedor de PostgreSQL del compose.yaml arrancado, desde la raíz:
--     psql -h localhost -p 5433 -U certidevs -d curso_sql -f 13-postgres-moderno/06-arrays/consultas.sql
--
--     duckdb -batch < 13-postgres-moderno/06-arrays/consultas.sql
--
-- Los comentarios con texto son los apartados de la lección del curso.



-- Declaración y construcción

CREATE TABLE articulos (
    id BIGSERIAL PRIMARY KEY,
    titulo TEXT NOT NULL,
    tags TEXT[] NOT NULL DEFAULT '{}',
    puntuaciones INT[] NOT NULL DEFAULT '{}',
    matriz_posiciones INT[][] DEFAULT NULL
);

INSERT INTO articulos (titulo, tags, puntuaciones, matriz_posiciones) VALUES
('PostgreSQL avanzado', ARRAY['sql', 'postgresql', 'avanzado'],
 ARRAY[5, 4, 5, 3], ARRAY[[1,2,3],[4,5,6]]);


-- Operadores fundamentales

-- Artículos con cualquier tag de la lista
SELECT id, titulo
FROM articulos
WHERE tags && ARRAY['sql', 'postgresql', 'mysql'];

-- Artículos con TODOS los tags requeridos
SELECT id, titulo
FROM articulos
WHERE tags @> ARRAY['sql', 'avanzado'];

-- Añadir un tag sin duplicar
--
-- En PostgreSQL no vale concatenar el texto suelto a un array: hay que usar
-- array_append o concatenar un array. La consulta de la lección va comentada
-- y debajo va la forma que sí funciona.
-- UPDATE articulos
-- SET tags = tags || 'nuevo'
-- WHERE id = 1 AND NOT (tags @> ARRAY['nuevo']);

UPDATE articulos
SET tags = array_append(tags, 'nuevo')
WHERE id = 1 AND NOT (tags @> ARRAY['nuevo']);


-- Indexación GIN para búsquedas rápidas

CREATE INDEX idx_articulos_tags ON articulos USING GIN (tags);

EXPLAIN ANALYZE
SELECT * FROM articulos WHERE tags @> ARRAY['postgresql'];


-- unnest: del array a las filas

SELECT id, titulo, tag
FROM articulos, unnest(tags) AS tag
WHERE tag LIKE 'post%';

-- Top 10 tags más usados en toda la tabla
SELECT tag, COUNT(*) AS frecuencia
FROM articulos, unnest(tags) AS tag
GROUP BY tag
ORDER BY frecuencia DESC
LIMIT 10;


-- WITH ORDINALITY: posición original

SELECT id, titulo, valor, posicion
FROM articulos,
     unnest(puntuaciones) WITH ORDINALITY AS u(valor, posicion)
WHERE id = 1
ORDER BY posicion;
-- valor=5 posición=1
-- valor=4 posición=2
-- valor=5 posición=3
-- valor=3 posición=4;


-- Caso práctico: ratings con gestión de cambios

SELECT
    id,
    titulo,
    AVG(valor) FILTER (WHERE posicion > array_length(puntuaciones, 1) - 3) AS media_ultimas_3,
    AVG(valor) AS media_total
FROM articulos,
     unnest(puntuaciones) WITH ORDINALITY AS u(valor, posicion)
GROUP BY id, titulo, puntuaciones;


-- Modificación de elementos concretos

UPDATE articulos
SET puntuaciones[2] = 10
WHERE id = 1;

-- Concatenar en una posición intermedia
--
-- Igual que antes: a un array se le concatena un array, no un texto suelto.
-- La consulta de la lección va comentada y debajo va la forma que funciona.
-- UPDATE articulos
-- SET tags = tags[1:2] || 'inserto' || tags[3:]
-- WHERE id = 1;

UPDATE articulos
SET tags = tags[1:2] || ARRAY['inserto'] || tags[3:]
WHERE id = 1;

UPDATE articulos
SET tags = array_remove(tags, 'tag-a-borrar');


-- Arrays multidimensionales

SELECT matriz_posiciones[1][2] AS celda
FROM articulos
WHERE id = 1;
-- 2

-- Asignar una celda
UPDATE articulos
SET matriz_posiciones[1][2] = 99
WHERE id = 1;


-- Arrays vs tabla relacionada

-- Array: tags simples, cabe en la fila
CREATE TABLE IF NOT EXISTS articulos (
    id BIGSERIAL PRIMARY KEY,
    titulo TEXT,
    tags TEXT[]
);

-- Tabla relacionada: comentarios, crecen sin límite y se modifican uno a uno
CREATE TABLE comentarios (
    id BIGSERIAL PRIMARY KEY,
    articulo_id BIGINT REFERENCES articulos(id),
    autor TEXT,
    contenido TEXT,
    creado_en TIMESTAMPTZ DEFAULT NOW()
);

