-- Limpiar una exportación con SQL
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 08-sintaxis-avanzada/06-limpiar-con-sql/consultas.sql
--
-- Los comentarios con texto son los apartados de la lección del curso.

-- Las tablas de Brújula
CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';
CREATE OR REPLACE TABLE exportacion_pedidos AS FROM 'datos/exportacion_pedidos.csv';
CREATE OR REPLACE TABLE ventas_semana AS FROM 'datos/ventas_semana.csv';


-- Cargar todo como texto

CREATE TABLE exportacion_texto AS
SELECT * FROM read_csv(
    'datos/exportacion_pedidos.csv',
    delim = ';',
    all_varchar = true,
    normalize_names = true
);


-- CAST se para, TRY_CAST no

-- La lección ejecuta esta consulta sabiendo que falla, para ver
-- el error. Aquí va comentada para que el fichero se ejecute entero:

-- SELECT CAST(uds AS INTEGER) FROM exportacion_texto;
SELECT
    no_pedido,
    uds,
    TRY_CAST(uds AS INTEGER) AS unidades
FROM exportacion_texto
WHERE TRY_CAST(uds AS INTEGER) IS NULL;


-- Fechas en dos formatos

SELECT
    count(*) AS filas,
    count(try_strptime(fecha, '%d/%m/%Y')) AS formato_dmy,
    count(try_strptime(fecha, '%Y-%m-%d')) AS formato_iso,
    count(try_strptime(fecha, ['%d/%m/%Y', '%Y-%m-%d'])) AS con_lista
FROM exportacion_texto;


-- Ciudades con espacios y mayúsculas

SELECT
    count(DISTINCT ciudad) AS escrituras,
    count(DISTINCT lower(ciudad)) AS en_minusculas,
    count(DISTINCT lower(trim(ciudad))) AS ciudades
FROM exportacion_texto;


-- Convertir cada columna y numerar las repetidas

CREATE TABLE exportacion_tipada AS
SELECT
    CAST(no_pedido AS BIGINT) AS pedido_id,
    CAST(try_strptime(fecha, ['%d/%m/%Y', '%Y-%m-%d']) AS DATE) AS fecha,
    coalesce(lower(trim(ciudad)), 'sin ciudad') AS ciudad,
    canal,
    categoria,
    producto,
    TRY_CAST(uds AS INTEGER) AS unidades,
    CAST(precio AS DECIMAL(10, 2)) AS precio,
    CAST(dto AS DECIMAL(4, 2)) AS descuento,
    CAST(
        replace(regexp_replace(importe_eur, ' ?€$', ''), ',', '.') AS DECIMAL(10, 2)
    ) AS importe
FROM exportacion_texto;

CREATE TABLE exportacion AS
SELECT *, row_number() OVER (PARTITION BY pedido_id, producto ORDER BY fecha) AS orden
FROM exportacion_tipada;


-- Dos tablas: limpias y descartadas

CREATE TABLE descartadas AS
SELECT *,
    CASE
        WHEN orden > 1 THEN 'repetida'
        WHEN unidades IS NULL OR unidades < 1 THEN 'cantidad no válida'
        ELSE 'importe no cuadra'
    END AS motivo
FROM exportacion
WHERE orden > 1 OR unidades IS NULL OR unidades < 1
   OR abs(importe - unidades * precio * (1 - descuento)) > 0.01;

CREATE TABLE ventas_limpias AS
SELECT pedido_id, fecha, ciudad, canal, categoria, producto,
    unidades, precio, descuento, importe
FROM exportacion
WHERE orden = 1 AND unidades >= 1
  AND abs(importe - unidades * precio * (1 - descuento)) <= 0.01;

SELECT motivo, count(*) AS filas
FROM descartadas
GROUP BY motivo
ORDER BY filas DESC;

SELECT
    (SELECT count(*) FROM exportacion_texto) AS partida,
    (SELECT count(*) FROM ventas_limpias) AS limpias,
    (SELECT count(*) FROM descartadas) AS descartadas;


-- En otros motores
--
-- read_csv con esas opciones y TRY_CAST son propios de DuckDB. En PostgreSQL
-- no hay TRY_CAST: se comprueba el texto con una expresión regular y solo
-- entonces se convierte. Va comentado porque este fichero es de DuckDB.

-- CASE
--     WHEN uds ~ '^[0-9]+$' THEN CAST(uds AS INTEGER)
--     ELSE NULL
-- END

