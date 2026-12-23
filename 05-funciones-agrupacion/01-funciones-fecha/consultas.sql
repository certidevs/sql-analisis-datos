-- Ventas por año, mes y día de la semana
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 05-funciones-agrupacion/01-funciones-fecha/consultas.sql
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


-- Ventas por año y mes

SELECT
    year(fecha) AS anio,
    month(fecha) AS mes,
    round(sum(importe), 2) AS importe,
    count(DISTINCT pedido_id) AS pedidos
FROM ventas
GROUP BY ALL
ORDER BY importe DESC
LIMIT 5;


-- Un mes sin año mezcla dos años

SELECT
    month(fecha) AS mes,
    round(sum(importe), 2) AS importe
FROM ventas
GROUP BY ALL
ORDER BY mes
LIMIT 3;


-- Comparar 2024 y 2025 mes a mes

SELECT
    month(fecha) AS mes,
    round(sum(importe) FILTER (WHERE year(fecha) = 2024), 2) AS y2024,
    round(sum(importe) FILTER (WHERE year(fecha) = 2025), 2) AS y2025
FROM ventas
GROUP BY ALL
ORDER BY mes;


-- Qué día de la semana compran

SELECT
    isodow(fecha) AS dia,
    CASE isodow(fecha)
        WHEN 1 THEN 'Lunes'
        WHEN 2 THEN 'Martes'
        WHEN 3 THEN 'Miércoles'
        WHEN 4 THEN 'Jueves'
        WHEN 5 THEN 'Viernes'
        WHEN 6 THEN 'Sábado'
        WHEN 7 THEN 'Domingo'
    END AS nombre,
    count(DISTINCT pedido_id) AS pedidos,
    round(sum(importe), 2) AS importe
FROM ventas
GROUP BY ALL
ORDER BY dia;


-- Comprobar hasta qué día llegan los datos

SELECT
    min(fecha) AS primera,
    max(fecha) AS ultima,
    date_diff('day', min(fecha), max(fecha)) AS dias,
    date_trunc('month', max(fecha)) AS mes_final
FROM ventas;

