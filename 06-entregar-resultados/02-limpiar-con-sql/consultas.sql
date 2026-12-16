-- Limpiar una exportación con SQL: entregar-resultados
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 06-entregar-resultados/02-limpiar-con-sql/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

CREATE TABLE exportacion_texto AS
SELECT * FROM read_csv(
    'datos/exportacion_pedidos.csv',
    delim = ';',
    all_varchar = true,
    normalize_names = true
);

-- La lección ejecuta esta consulta a propósito sabiendo que falla,
-- para ver el error. Aquí va comentada para que el fichero se ejecute
-- entero:
-- SELECT CAST(uds AS INTEGER) FROM exportacion_texto;

SELECT
    no_pedido,
    uds,
    TRY_CAST(uds AS INTEGER) AS unidades
FROM exportacion_texto
WHERE TRY_CAST(uds AS INTEGER) IS NULL;

SELECT
    count(*) AS filas,
    count(try_strptime(fecha, '%d/%m/%Y')) AS formato_dmy,
    count(try_strptime(fecha, '%Y-%m-%d')) AS formato_iso,
    count(try_strptime(fecha, ['%d/%m/%Y', '%Y-%m-%d'])) AS con_lista
FROM exportacion_texto;

SELECT
    count(DISTINCT ciudad) AS escrituras,
    count(DISTINCT lower(ciudad)) AS en_minusculas,
    count(DISTINCT lower(trim(ciudad))) AS ciudades
FROM exportacion_texto;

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
