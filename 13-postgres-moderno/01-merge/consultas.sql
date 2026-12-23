-- Sincronizar tablas con MERGE
-- Curso SQL de CertiDevs.
--
-- El fichero crea sus tablas al principio, así que se ejecuta solo.
-- Con el contenedor de PostgreSQL del compose.yaml arrancado, desde la raíz:
--     psql -h localhost -p 5433 -U certidevs -d curso_sql -f 13-postgres-moderno/01-merge/consultas.sql
--
--     duckdb -batch < 13-postgres-moderno/01-merge/consultas.sql
--
-- Los comentarios con texto son los apartados de la lección del curso.



-- Sintaxis general
--
-- Es el molde de MERGE, con nombres de ejemplo. Aquí va comentado porque no
-- apunta a tablas que existan; el caso práctico de debajo sí se ejecuta.

-- MERGE INTO destino AS d
-- USING fuente AS f
--    ON d.clave = f.clave
-- WHEN MATCHED THEN
--     UPDATE SET columna = f.valor
-- WHEN NOT MATCHED THEN
--     INSERT (clave, columna) VALUES (f.clave, f.valor);


-- Caso práctico: sincronizar productos

CREATE TABLE productos (
    sku TEXT PRIMARY KEY,
    nombre TEXT NOT NULL,
    precio NUMERIC(10,2) NOT NULL,
    activo BOOLEAN NOT NULL,
    actualizado_en TIMESTAMPTZ
);

INSERT INTO productos VALUES
    ('BRU-001', 'Café molido', 44.90, true, NULL),
    ('BRU-002', 'Té verde', 19.90, true, NULL),
    ('BRU-003', 'Taza cerámica', 12.50, true, NULL);

CREATE TEMP TABLE precios_staging (
    sku TEXT PRIMARY KEY,
    nombre TEXT NOT NULL,
    precio NUMERIC(10,2) NOT NULL,
    activo BOOLEAN NOT NULL
);

INSERT INTO precios_staging VALUES
    ('BRU-001', 'Café molido', 46.50, true),
    ('BRU-002', 'Té verde', 19.90, false),
    ('BRU-004', 'Infusión rooibos', 8.75, true);

MERGE INTO productos AS p
USING precios_staging AS s
   ON p.sku = s.sku
WHEN MATCHED AND (p.nombre, p.precio, p.activo)
    IS DISTINCT FROM (s.nombre, s.precio, s.activo) THEN
    UPDATE SET nombre = s.nombre,
               precio = s.precio,
               activo = s.activo,
               actualizado_en = CURRENT_TIMESTAMP
WHEN NOT MATCHED THEN
    INSERT (sku, nombre, precio, activo, actualizado_en)
    VALUES (s.sku, s.nombre, s.precio, s.activo, CURRENT_TIMESTAMP);

SELECT sku, nombre, precio, activo FROM productos ORDER BY sku;


-- Borrar filas desde MERGE

CREATE TABLE inventario (sku TEXT PRIMARY KEY, stock INT NOT NULL);
CREATE TABLE ventas_dia (sku TEXT PRIMARY KEY, unidades_vendidas INT NOT NULL);

INSERT INTO inventario VALUES ('BRU-001', 12), ('BRU-002', 5), ('BRU-003', 8);
INSERT INTO ventas_dia VALUES ('BRU-001', 4), ('BRU-002', 5);

MERGE INTO inventario AS i
USING ventas_dia AS v
   ON i.sku = v.sku
WHEN MATCHED AND i.stock - v.unidades_vendidas <= 0 THEN
    DELETE
WHEN MATCHED THEN
    UPDATE SET stock = i.stock - v.unidades_vendidas;


-- WHEN NOT MATCHED BY SOURCE

CREATE TABLE categorias (id INT PRIMARY KEY, nombre TEXT NOT NULL);
CREATE TABLE categorias_origen (id INT PRIMARY KEY, nombre TEXT NOT NULL);

INSERT INTO categorias VALUES (1, 'Café'), (2, 'Té'), (3, 'Menaje');
INSERT INTO categorias_origen VALUES (1, 'Café'), (2, 'Infusiones'), (4, 'Accesorios');

MERGE INTO categorias AS c
USING categorias_origen AS s
   ON c.id = s.id
WHEN NOT MATCHED BY SOURCE THEN
    DELETE
WHEN NOT MATCHED THEN
    INSERT (id, nombre) VALUES (s.id, s.nombre)
WHEN MATCHED AND c.nombre <> s.nombre THEN
    UPDATE SET nombre = s.nombre;

SELECT id, nombre FROM categorias ORDER BY id;


-- RETURNING para auditar el resultado

-- Llega un producto nuevo del proveedor
INSERT INTO precios_staging VALUES ('BRU-005', 'Prensa francesa', 24.90, true);

MERGE INTO productos AS p
USING precios_staging AS s
   ON p.sku = s.sku
WHEN MATCHED THEN
    UPDATE SET precio = s.precio
WHEN NOT MATCHED THEN
    INSERT (sku, nombre, precio, activo)
    VALUES (s.sku, s.nombre, s.precio, s.activo)
RETURNING merge_action(), p.sku, p.precio;


-- Consideraciones de concurrencia

BEGIN ISOLATION LEVEL SERIALIZABLE;

MERGE INTO productos AS p
USING precios_staging AS s
   ON p.sku = s.sku
WHEN MATCHED THEN UPDATE SET precio = s.precio
WHEN NOT MATCHED THEN
    INSERT (sku, nombre, precio, activo)
    VALUES (s.sku, s.nombre, s.precio, s.activo);

COMMIT;

