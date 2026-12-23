-- CTE recursivas: jerarquías y grafos
-- Curso SQL de CertiDevs.
--
-- El fichero crea sus tablas al principio, así que se ejecuta solo.
-- Con el contenedor de PostgreSQL del compose.yaml arrancado, desde la raíz:
--     psql -h localhost -p 5433 -U certidevs -d curso_sql -f 13-postgres-moderno/04-cte-recursivas/consultas.sql
--
--     duckdb -batch < 13-postgres-moderno/04-cte-recursivas/consultas.sql
--
-- Los comentarios con texto son los apartados de la lección del curso.



-- Anatomía de una CTE recursiva

WITH RECURSIVE numeros AS (
    SELECT 1 AS n                  -- ancla
    UNION ALL
    SELECT n + 1 FROM numeros      -- recursiva
    WHERE n < 10
)
SELECT * FROM numeros;


-- Árbol jerárquico con ruta ordenable

CREATE TABLE categorias (
    id INT PRIMARY KEY,
    nombre TEXT NOT NULL,
    parent_id INT REFERENCES categorias(id),
    sort_order INT NOT NULL DEFAULT 0
);

INSERT INTO categorias (id, nombre, parent_id, sort_order) VALUES
    (1, 'Tienda', NULL, 0),
    (2, 'Café', 1, 1),
    (3, 'Té', 1, 2),
    (4, 'En grano', 2, 1),
    (5, 'Molido', 2, 2),
    (6, 'Infusiones', 3, 1);

WITH RECURSIVE arbol AS (
    SELECT id, nombre, parent_id, 0 AS profundidad,
           ARRAY[sort_order, id] AS ruta_orden, ARRAY[nombre] AS ruta_nombres
    FROM categorias
    WHERE parent_id IS NULL
    UNION ALL
    SELECT c.id, c.nombre, c.parent_id, a.profundidad + 1,
           a.ruta_orden || c.sort_order || c.id, a.ruta_nombres || c.nombre
    FROM categorias c
    INNER JOIN arbol a ON c.parent_id = a.id
)
SELECT REPEAT('  ', profundidad) || nombre AS categoria_indentada,
       array_to_string(ruta_nombres, ' / ') AS ruta_completa,
       profundidad
FROM arbol
ORDER BY ruta_orden;


-- Detección de ciclos en grafos

CREATE TEMP TABLE aristas (
    origen TEXT NOT NULL,
    destino TEXT NOT NULL
);

INSERT INTO aristas VALUES
    ('A', 'B'),
    ('B', 'C'),
    ('C', 'A'),
    ('B', 'D');

WITH RECURSIVE rutas AS (
    SELECT origen, destino, ARRAY[origen, destino] AS path
    FROM aristas
    WHERE origen = 'A'
    UNION ALL
    SELECT a.origen, a.destino, r.path || a.destino
    FROM aristas a
    INNER JOIN rutas r ON r.destino = a.origen
)
CYCLE destino SET es_ciclo USING ciclo_path
SELECT origen, destino, path, es_ciclo FROM rutas ORDER BY path;

WITH RECURSIVE rutas AS (
    SELECT origen, destino, ARRAY[origen, destino] AS visitados
    FROM aristas
    WHERE origen = 'A'
    UNION ALL
    SELECT a.origen, a.destino, r.visitados || a.destino
    FROM aristas a
    INNER JOIN rutas r ON r.destino = a.origen
    WHERE NOT (a.destino = ANY(r.visitados))
)
SELECT * FROM rutas;


-- Bill of Materials con cantidades acumuladas

CREATE TABLE componentes (
    producto_id INT,
    componente_id INT,
    cantidad NUMERIC(10,3) NOT NULL,
    PRIMARY KEY (producto_id, componente_id)
);

INSERT INTO componentes VALUES
    (1001, 2001, 1), (1001, 2002, 4), (1001, 3003, 8),
    (2001, 3001, 1), (2001, 3002, 0.5), (2001, 3003, 4),
    (2002, 3003, 2), (2002, 3004, 1);

WITH RECURSIVE explosion AS (
    SELECT producto_id, componente_id, cantidad::numeric AS cantidad_acumulada, 1 AS nivel
    FROM componentes
    WHERE producto_id = 1001
    UNION ALL
    SELECT e.producto_id, c.componente_id, e.cantidad_acumulada * c.cantidad, e.nivel + 1
    FROM componentes c
    INNER JOIN explosion e ON c.producto_id = e.componente_id
    WHERE e.nivel < 10
)
SELECT componente_id, SUM(cantidad_acumulada) AS cantidad_total
FROM explosion
WHERE componente_id NOT IN (SELECT producto_id FROM componentes)
GROUP BY componente_id
ORDER BY cantidad_total DESC;


-- Limitar profundidad como protección

WITH RECURSIVE descendientes AS (
    SELECT id, parent_id, 0 AS nivel
    FROM categorias
    WHERE id = 1
    UNION ALL
    SELECT c.id, c.parent_id, d.nivel + 1
    FROM categorias c
    INNER JOIN descendientes d ON c.parent_id = d.id
    WHERE d.nivel < 50
)
SELECT * FROM descendientes;


-- Búsqueda en anchura vs profundidad

WITH RECURSIVE arbol AS (
    SELECT id, parent_id, nombre
    FROM categorias
    WHERE parent_id IS NULL
    UNION ALL
    SELECT c.id, c.parent_id, c.nombre
    FROM categorias c
    INNER JOIN arbol a ON c.parent_id = a.id
)
SEARCH BREADTH FIRST BY id SET orden_visita
SELECT * FROM arbol ORDER BY orden_visita;

