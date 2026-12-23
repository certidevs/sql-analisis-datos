-- Cuando el total sale de más
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 07-joins-subconsultas/03-totales-duplicados/consultas.sql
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


-- Por qué una unión repite filas

SELECT pe.pedido_id, l.linea_id, l.producto_id
FROM pedidos AS pe
JOIN lineas AS l ON l.pedido_id = pe.pedido_id
WHERE pe.pedido_id = 50027;


-- Caso 1: contar pedidos después de unir líneas

SELECT count(*) AS filas, count(DISTINCT pe.pedido_id) AS pedidos
FROM pedidos AS pe
JOIN lineas AS l ON l.pedido_id = pe.pedido_id;


-- Caso 2: la media de las opiniones

SELECT round(avg(o.puntuacion), 2) AS media
FROM opiniones AS o;

SELECT round(avg(o.puntuacion), 2) AS media
FROM opiniones AS o
JOIN lineas AS l ON l.pedido_id = o.pedido_id;


-- Caso 3: contar clientes después de dos uniones

SELECT count(*) AS filas, count(DISTINCT c.cliente_id) AS clientes
FROM clientes AS c
JOIN pedidos AS pe ON pe.cliente_id = c.cliente_id
JOIN lineas AS l ON l.pedido_id = pe.pedido_id;

