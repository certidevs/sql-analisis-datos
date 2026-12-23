-- Elegir columnas con SELECT
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 02-select-filtros-orden/01-elegir-columnas/consultas.sql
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


-- Pedir solo las columnas que necesitas

SELECT * FROM productos LIMIT 5;


-- Elegir columnas y calcular el margen

SELECT
    producto,
    precio,
    coste,
    round(precio - coste, 2) AS margen,
    round((precio - coste) / precio * 100, 1) AS margen_pct
FROM productos
LIMIT 5;


-- Un alias que sí se reutiliza

SELECT
    precio - coste AS margen,
    round(margen / precio * 100, 1) AS margen_pct
FROM productos
LIMIT 5;


-- Cuando escribes mal un nombre

-- La lección ejecuta esta consulta sabiendo que falla, para ver
-- el error. Aquí va comentada para que el fichero se ejecute entero:

-- SELECT producto, precio_ FROM productos LIMIT 5;

-- Qué valores existen: DISTINCT

-- Los canales en los que se vende
SELECT DISTINCT canal FROM pedidos;

-- Los estados que puede tener un pedido
SELECT DISTINCT estado FROM pedidos;

