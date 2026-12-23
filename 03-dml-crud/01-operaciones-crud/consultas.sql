-- Las cuatro operaciones CRUD
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 03-dml-crud/01-operaciones-crud/consultas.sql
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


-- Operaciones CRUD

INSERT INTO productos (producto_id, producto, precio)
VALUES (9001, 'Mochila Sierra', 79.90);

SELECT producto_id, producto, precio
FROM productos
WHERE producto_id = 9001;

UPDATE productos
SET precio = 74.90
WHERE producto_id = 9001;

SELECT producto_id, producto, precio
FROM productos
WHERE producto_id = 9001;

DELETE FROM productos
WHERE producto_id = 9001;

SELECT COUNT(*) AS productos_restantes
FROM productos
WHERE producto_id = 9001;

