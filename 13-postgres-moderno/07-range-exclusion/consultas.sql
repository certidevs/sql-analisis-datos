-- Tipos range y restricciones de exclusión
-- Curso SQL de CertiDevs.
--
-- El fichero crea sus tablas al principio, así que se ejecuta solo.
-- Con el contenedor de PostgreSQL del compose.yaml arrancado, desde la raíz:
--     psql -h localhost -p 5433 -U certidevs -d curso_sql -f 13-postgres-moderno/07-range-exclusion/consultas.sql
--
--     duckdb -batch < 13-postgres-moderno/07-range-exclusion/consultas.sql
--
-- Los comentarios con texto son los apartados de la lección del curso.



-- Sintaxis y bordes

SELECT
    '[1, 10]'::int4range AS cerrado,
    '(1, 10)'::int4range AS abierto,
    '[1, 10)'::int4range AS semi_abierto,
    'empty'::int4range AS vacio;


-- Caso práctico: reservas de salas sin solapes

CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE reservas (
    id BIGSERIAL PRIMARY KEY,
    sala_id INT NOT NULL,
    periodo TSTZRANGE NOT NULL,
    organizador TEXT NOT NULL,
    creado_en TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

ALTER TABLE reservas
    ADD CONSTRAINT no_solapes_por_sala
    EXCLUDE USING gist (
        sala_id WITH =,
        periodo WITH &&
    );

-- Esto funciona
INSERT INTO reservas (sala_id, periodo, organizador) VALUES
    (1, '[2026-04-15 10:00+00, 2026-04-15 11:00+00)', 'alice'),
    (1, '[2026-04-15 11:00+00, 2026-04-15 12:00+00)', 'bob');

-- Esto falla con conflicting key value, y va comentado para que el fichero se
-- ejecute entero:
-- INSERT INTO reservas (sala_id, periodo, organizador) VALUES
--     (1, '[2026-04-15 10:30+00, 2026-04-15 11:30+00)', 'carol');
-- ERROR: conflicting key value violates exclusion constraint "no_solapes_por_sala";


-- Operadores de rango

SELECT
    '[1, 10]'::int4range && '[5, 15]'::int4range AS solapan,        -- true
    '[1, 10]'::int4range @> 5 AS contiene_valor,                   -- true
    '[1, 10]'::int4range * '[5, 15]'::int4range AS interseccion,   -- [5,11)
    '[1, 5]'::int4range -|- '[6, 10]'::int4range AS adyacentes;    -- true;


-- Funciones de extracción

SELECT
    lower(periodo) AS inicio,
    upper(periodo) AS fin,
    lower_inc(periodo) AS inicio_inclusivo,
    upper_inc(periodo) AS fin_inclusivo,
    isempty(periodo) AS vacio,
    upper(periodo) - lower(periodo) AS duracion
FROM reservas
WHERE id = 1;


-- Daterange para periodos por días

CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE precios_promocion (
    id SERIAL PRIMARY KEY,
    producto_id INT NOT NULL,
    precio NUMERIC(10,2) NOT NULL,
    vigencia DATERANGE NOT NULL,
    EXCLUDE USING gist (
        producto_id WITH =,
        vigencia WITH &&
    )
);

INSERT INTO precios_promocion (producto_id, precio, vigencia) VALUES
    (1, 100.00, '[2026-01-01, 2026-02-01)'),
    (1, 90.00,  '[2026-02-01, 2026-03-01)'),
    (1, 80.00,  '[2026-03-01, 2026-04-01)');

SELECT precio
FROM precios_promocion
WHERE producto_id = 1
  AND vigencia @> DATE '2026-02-15';


-- Multirange types

SELECT '{[1,10], [20,30]}'::int4multirange;

-- Operaciones similares
SELECT '{[1,10]}'::int4multirange + '{[20,30]}'::int4multirange;
-- {[1,11), [20,31)};

