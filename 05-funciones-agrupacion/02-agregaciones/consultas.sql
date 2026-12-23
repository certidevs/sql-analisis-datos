-- Contar, sumar y calcular medias
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 05-funciones-agrupacion/02-agregaciones/consultas.sql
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


-- Contar filas y contar pedidos

SELECT
    count(*) AS filas,
    count(producto) AS con_producto,
    count(DISTINCT pedido_id) AS pedidos
FROM ventas;

SELECT count(*) AS devueltos
FROM pedidos
WHERE estado = 'Devuelto';


-- Sumar importes y calcular medias

SELECT
    round(sum(importe), 2) AS facturado,
    round(avg(importe), 2) AS media_por_linea,
    min(importe) AS minimo,
    max(importe) AS maximo
FROM ventas;


-- Dividir entre pedidos, no entre filas

SELECT
    round(avg(importe), 2) AS media_por_linea,
    round(sum(importe) / count(DISTINCT pedido_id), 2) AS gasto_por_pedido
FROM ventas;


-- Media y mediana

SELECT
    round(avg(importe), 2) AS media,
    round(median(importe), 2) AS mediana
FROM ventas;


-- Filtrar antes de sumar

SELECT
    round(sum(importe), 2) AS facturado_2025,
    count(DISTINCT pedido_id) AS pedidos_2025
FROM ventas
WHERE fecha >= '2025-01-01' AND fecha < '2026-01-01';

