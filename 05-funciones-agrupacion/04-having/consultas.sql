-- Filtrar grupos con HAVING
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 05-funciones-agrupacion/04-having/consultas.sql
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


-- Filtrar grupos con HAVING

SELECT
    producto,
    count(DISTINCT pedido_id) AS pedidos,
    round(sum(importe), 2) AS importe_2025
FROM ventas
WHERE fecha >= '2025-01-01' AND fecha < '2026-01-01'
GROUP BY producto
HAVING sum(importe) > 20000
ORDER BY importe_2025 DESC;


-- El error: una suma dentro de WHERE

-- La lección ejecuta esta consulta sabiendo que falla, para ver
-- el error. Aquí va comentada para que el fichero se ejecute entero:

-- SELECT producto
-- FROM ventas
-- WHERE sum(importe) > 20000
-- GROUP BY producto;

-- Grupos con pocas compras

SELECT
    producto,
    canal,
    count(DISTINCT pedido_id) AS pedidos,
    round(avg(importe), 2) AS media_por_linea
FROM ventas
GROUP BY producto, canal
ORDER BY media_por_linea DESC
LIMIT 5;

SELECT
    producto,
    canal,
    count(DISTINCT pedido_id) AS pedidos,
    round(avg(importe), 2) AS media_por_linea
FROM ventas
GROUP BY producto, canal
HAVING count(DISTINCT pedido_id) >= 30
ORDER BY media_por_linea DESC
LIMIT 5;

