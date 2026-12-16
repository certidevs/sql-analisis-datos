-- Contar, sumar y calcular medias: agrupar-resumir
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 03-agrupar-resumir/01-agregaciones/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

SELECT
    count(*) AS filas,
    count(producto) AS con_producto,
    count(DISTINCT pedido_id) AS pedidos
FROM ventas;

SELECT count(*) AS devueltos
FROM pedidos
WHERE estado = 'Devuelto';

SELECT
    round(sum(importe), 2) AS facturado,
    round(avg(importe), 2) AS media_por_linea,
    min(importe) AS minimo,
    max(importe) AS maximo
FROM ventas;

SELECT
    round(avg(importe), 2) AS media_por_linea,
    round(sum(importe) / count(DISTINCT pedido_id), 2) AS gasto_por_pedido
FROM ventas;

SELECT
    round(avg(importe), 2) AS media,
    round(median(importe), 2) AS mediana
FROM ventas;

SELECT
    round(sum(importe), 2) AS facturado_2025,
    count(DISTINCT pedido_id) AS pedidos_2025
FROM ventas
WHERE fecha >= '2025-01-01' AND fecha < '2026-01-01';
