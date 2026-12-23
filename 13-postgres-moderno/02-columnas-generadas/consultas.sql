-- Columnas generadas con GENERATED ALWAYS AS
-- Curso SQL de CertiDevs.
--
-- El fichero crea sus tablas al principio, así que se ejecuta solo.
-- Con el contenedor de PostgreSQL del compose.yaml arrancado, desde la raíz:
--     psql -h localhost -p 5433 -U certidevs -d curso_sql -f 13-postgres-moderno/02-columnas-generadas/consultas.sql
--
--     duckdb -batch < 13-postgres-moderno/02-columnas-generadas/consultas.sql
--
-- Los comentarios con texto son los apartados de la lección del curso.



-- Definición básica

CREATE TABLE pedidos_lineas (
    id BIGSERIAL PRIMARY KEY,
    pedido_id BIGINT NOT NULL,
    producto_id BIGINT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    precio_unitario NUMERIC(10,2) NOT NULL,
    descuento_pct NUMERIC(5,2) NOT NULL DEFAULT 0,
    importe NUMERIC(12,2) GENERATED ALWAYS AS (
        cantidad * precio_unitario * (1 - descuento_pct / 100)
    ) STORED
);

INSERT INTO pedidos_lineas (pedido_id, producto_id, cantidad, precio_unitario, descuento_pct)
VALUES (1, 100, 3, 50.00, 10);

SELECT cantidad, precio_unitario, descuento_pct, importe FROM pedidos_lineas;
-- 3 | 50.00 | 10.00 | 135.00

-- Intentar escribir la columna generada falla, y va comentado para que el
-- fichero se ejecute entero. El error es: cannot insert a non-DEFAULT value
-- into column "importe".
-- INSERT INTO pedidos_lineas (pedido_id, producto_id, cantidad, precio_unitario, importe)
-- VALUES (1, 101, 1, 20.00, 999);


-- Restricciones de la expresión

CREATE TABLE clientes (
    id BIGSERIAL PRIMARY KEY,
    nombre TEXT NOT NULL,
    email TEXT NOT NULL,
    email_lower TEXT GENERATED ALWAYS AS (LOWER(email)) STORED,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE UNIQUE INDEX ux_clientes_email_lower ON clientes (email_lower);


-- Caso clásico: tsvector para full-text search

CREATE TABLE articulos (
    id BIGSERIAL PRIMARY KEY,
    titulo TEXT NOT NULL,
    cuerpo TEXT NOT NULL,
    busqueda_fts TSVECTOR GENERATED ALWAYS AS (
        setweight(to_tsvector('spanish', coalesce(titulo, '')), 'A') ||
        setweight(to_tsvector('spanish', coalesce(cuerpo, '')), 'B')
    ) STORED
);

CREATE INDEX idx_articulos_fts ON articulos USING GIN (busqueda_fts);

INSERT INTO articulos (titulo, cuerpo) VALUES
    ('Índices en PostgreSQL', 'Un índice acelera las consultas avanzadas sobre tablas grandes.'),
    ('PostgreSQL avanzado', 'Repaso de particionamiento, réplicas y búsqueda de texto.'),
    ('Cafeteras de Brújula', 'Cómo limpiar tu cafetera paso a paso.');

SELECT id, titulo, ts_rank_cd(busqueda_fts, query) AS relevancia
FROM articulos, websearch_to_tsquery('spanish', 'postgresql avanzado') AS query
WHERE busqueda_fts @@ query
ORDER BY relevancia DESC
LIMIT 20;


-- Indexar columnas generadas

CREATE TABLE eventos (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    payload JSONB NOT NULL,
    tipo TEXT GENERATED ALWAYS AS (payload->>'tipo') STORED,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_eventos_tipo ON eventos (tipo);
CREATE INDEX idx_eventos_user_tipo ON eventos (user_id, tipo);


-- Modificación del esquema

ALTER TABLE pedidos_lineas ALTER COLUMN importe
    SET EXPRESSION AS (cantidad * precio_unitario);

SELECT cantidad, precio_unitario, descuento_pct, importe FROM pedidos_lineas;

ALTER TABLE pedidos_lineas DROP COLUMN importe;
ALTER TABLE pedidos_lineas ADD COLUMN importe NUMERIC(12,2)
    GENERATED ALWAYS AS (cantidad * precio_unitario) STORED;

