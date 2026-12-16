-- Elegir columnas con SELECT: primera-consulta
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 01-primera-consulta/03-select-columnas/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

SELECT * FROM productos LIMIT 5;

SELECT
    producto,
    precio,
    coste,
    round(precio - coste, 2) AS margen,
    round((precio - coste) / precio * 100, 1) AS margen_pct
FROM productos
LIMIT 5;

SELECT
    precio - coste AS margen,
    round(margen / precio * 100, 1) AS margen_pct
FROM productos
LIMIT 5;

-- La lección ejecuta esta consulta a propósito sabiendo que falla,
-- para ver el error. Aquí va comentada para que el fichero se ejecute
-- entero:
-- SELECT producto, precio_ FROM productos LIMIT 5;

-- Los canales en los que se vende
SELECT DISTINCT canal FROM pedidos;

-- Los estados que puede tener un pedido
SELECT DISTINCT estado FROM pedidos;
