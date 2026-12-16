-- Clasificar con CASE y sacar porcentajes: agrupar-resumir
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 03-agrupar-resumir/04-case-porcentajes/consultas.sql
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
    CASE
        WHEN descuento = 0 THEN 'Sin descuento'
        WHEN descuento <= 0.1 THEN 'Hasta 10 %'
        ELSE 'Más del 10 %'
    END AS tramo,
    count(*) AS lineas,
    round(sum(importe), 2) AS importe
FROM ventas
GROUP BY CASE
    WHEN descuento = 0 THEN 'Sin descuento'
    WHEN descuento <= 0.1 THEN 'Hasta 10 %'
    ELSE 'Más del 10 %'
END
ORDER BY tramo;

SELECT
    CASE WHEN descuento = 0 THEN 'Sin descuento' END AS tramo,
    count(*) AS lineas
FROM ventas
GROUP BY CASE WHEN descuento = 0 THEN 'Sin descuento' END;

SELECT
    round(sum(CASE WHEN descuento > 0 THEN importe END), 2) AS con_descuento_case,
    round(sum(importe) FILTER (WHERE descuento > 0), 2) AS con_descuento_filter,
    round(100.0 * sum(importe) FILTER (WHERE descuento > 0) / sum(importe), 1) AS pct_importe,
    round(100.0 * count(*) FILTER (WHERE descuento > 0) / count(*), 1) AS pct_lineas
FROM ventas;

SELECT
    categoria,
    round(sum(importe), 2) AS importe,
    round(sum(importe) * 100.0 / sum(sum(importe)) OVER (), 1) AS porcentaje
FROM ventas
GROUP BY categoria
ORDER BY importe DESC;

SELECT
    count(*) FILTER (WHERE descuento > 0) * 100.0 / count(*) AS sin_proteccion,
    count(*) FILTER (WHERE descuento > 0) * 100.0 / nullif(count(*), 0) AS con_nullif
FROM ventas
WHERE fecha >= '2026-01-01';
