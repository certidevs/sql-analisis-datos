-- Filtrar grupos con HAVING: agrupar-resumir
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 03-agrupar-resumir/03-having/consultas.sql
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
    producto,
    count(DISTINCT pedido_id) AS pedidos,
    round(sum(importe), 2) AS importe_2025
FROM ventas
WHERE fecha >= '2025-01-01' AND fecha < '2026-01-01'
GROUP BY producto
HAVING sum(importe) > 20000
ORDER BY importe_2025 DESC;

-- La lección ejecuta esta consulta a propósito sabiendo que falla,
-- para ver el error. Aquí va comentada para que el fichero se ejecute
-- entero:
-- SELECT producto
-- FROM ventas
-- WHERE sum(importe) > 20000
-- GROUP BY producto;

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
