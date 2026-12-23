-- Clasificar con CASE y sacar porcentajes
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 05-funciones-agrupacion/05-case-porcentajes/consultas.sql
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


-- Tramos con CASE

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


-- Qué pasa sin ELSE

SELECT
    CASE WHEN descuento = 0 THEN 'Sin descuento' END AS tramo,
    count(*) AS lineas
FROM ventas
GROUP BY CASE WHEN descuento = 0 THEN 'Sin descuento' END;


-- Contar y sumar solo lo que cumple una condición

SELECT
    round(sum(CASE WHEN descuento > 0 THEN importe END), 2) AS con_descuento_case,
    round(sum(importe) FILTER (WHERE descuento > 0), 2) AS con_descuento_filter,
    round(100.0 * sum(importe) FILTER (WHERE descuento > 0) / sum(importe), 1) AS pct_importe,
    round(100.0 * count(*) FILTER (WHERE descuento > 0) / count(*), 1) AS pct_lineas
FROM ventas;


-- Porcentaje sobre el total

SELECT
    categoria,
    round(sum(importe), 2) AS importe,
    round(sum(importe) * 100.0 / sum(sum(importe)) OVER (), 1) AS porcentaje
FROM ventas
GROUP BY categoria
ORDER BY importe DESC;


-- Dividir entre cero

SELECT
    count(*) FILTER (WHERE descuento > 0) * 100.0 / count(*) AS sin_proteccion,
    count(*) FILTER (WHERE descuento > 0) * 100.0 / nullif(count(*), 0) AS con_nullif
FROM ventas
WHERE fecha >= '2026-01-01';

