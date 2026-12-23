-- Agrupar con GROUP BY
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 05-funciones-agrupacion/03-group-by/consultas.sql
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


-- Una fila por categoría

SELECT
    categoria,
    count(DISTINCT pedido_id) AS pedidos,
    round(sum(importe), 2) AS facturado,
    round(sum(importe) / count(DISTINCT pedido_id), 2) AS gasto_por_pedido
FROM ventas
GROUP BY categoria
ORDER BY facturado DESC;


-- Agrupar por dos columnas

SELECT
    categoria,
    canal,
    round(sum(importe), 2) AS facturado
FROM ventas
GROUP BY categoria, canal
ORDER BY facturado DESC
LIMIT 5;


-- Comprobar que los grupos suman el total

SELECT
    canal,
    count(DISTINCT pedido_id) AS pedidos,
    round(sum(importe), 2) AS facturado
FROM ventas
GROUP BY canal;


-- El error: una columna fuera del GROUP BY

-- La lección ejecuta esta consulta sabiendo que falla, para ver
-- el error. Aquí va comentada para que el fichero se ejecute entero:

-- SELECT
--     categoria,
--     canal,
--     sum(importe) AS facturado
-- FROM ventas
-- GROUP BY categoria;
