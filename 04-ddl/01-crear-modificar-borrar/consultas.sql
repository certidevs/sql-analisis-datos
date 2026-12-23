-- Crear, modificar y borrar una tabla
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 04-ddl/01-crear-modificar-borrar/consultas.sql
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


-- Qué es DDL

CREATE TABLE productos_demo (
    producto_id INTEGER PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL CHECK (precio > 0)
);

SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'productos_demo'
ORDER BY ordinal_position;

SELECT COUNT(*) AS filas FROM productos_demo;

ALTER TABLE productos_demo
ADD COLUMN stock INTEGER NOT NULL DEFAULT 0;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'productos_demo' AND column_name = 'stock';

DROP TABLE productos_demo;

SELECT COUNT(*) AS tablas_restantes
FROM information_schema.tables
WHERE table_name = 'productos_demo';

