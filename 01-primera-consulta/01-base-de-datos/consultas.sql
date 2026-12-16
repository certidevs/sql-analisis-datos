-- De la hoja de cálculo a la base de datos: primera-consulta
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 01-primera-consulta/01-base-de-datos/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

SELECT * FROM pedidos LIMIT 5;

SELECT * FROM clientes LIMIT 5;

SELECT
    pedidos.canal,
    count(DISTINCT pedidos.pedido_id) AS pedidos,
    round(sum(lineas.unidades * lineas.precio * (1 - lineas.descuento)), 2) AS importe
FROM lineas
JOIN pedidos ON pedidos.pedido_id = lineas.pedido_id
WHERE pedidos.estado = 'Entregado'
GROUP BY pedidos.canal
ORDER BY importe DESC;

SELECT
    pedidos.canal,
    count(DISTINCT pedidos.pedido_id) AS pedidos,
    round(sum(lineas.unidades * lineas.precio * (1 - lineas.descuento)), 2) AS importe
FROM lineas
JOIN pedidos ON pedidos.pedido_id = lineas.pedido_id
GROUP BY pedidos.canal
ORDER BY importe DESC;
