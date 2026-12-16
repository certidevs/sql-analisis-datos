-- Claves y relaciones entre tablas: unir-tablas
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 04-unir-tablas/01-claves-relaciones/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

SELECT * FROM pedidos WHERE pedido_id = 50027;

SELECT * FROM clientes WHERE cliente_id = 78;

SELECT * FROM lineas WHERE pedido_id = 50027;

SELECT * FROM productos WHERE producto_id IN (112, 114, 120);

SELECT * FROM opiniones WHERE pedido_id = 50027;

SELECT count(*) AS filas, count(DISTINCT cliente_id) AS clientes_distintos
FROM clientes;

SELECT count(*) AS pedidos_sin_cliente
FROM pedidos
WHERE cliente_id NOT IN (SELECT cliente_id FROM clientes);

SELECT count(*) AS pedidos
FROM pedidos
WHERE cliente_id = 78;

SELECT count(*) AS filas, count(DISTINCT pedido_id) AS pedidos_distintos
FROM opiniones;

-- La lección ejecuta esta consulta a propósito sabiendo que falla,
-- para ver el error. Aquí va comentada para que el fichero se ejecute
-- entero:
-- SELECT pedido_id, ciudad FROM pedidos;
