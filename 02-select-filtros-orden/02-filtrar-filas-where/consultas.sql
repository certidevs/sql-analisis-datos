-- Filtrar filas con WHERE
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 02-select-filtros-orden/02-filtrar-filas-where/consultas.sql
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


-- Contar antes de filtrar

SELECT count(*)
FROM pedidos;


-- Quedarse con las filas de una condición

SELECT count(*)
FROM pedidos
WHERE canal = 'App';


-- Un texto va entre comillas simples

-- La lección ejecuta esta consulta sabiendo que falla, para ver
-- el error. Aquí va comentada para que el fichero se ejecute entero:

-- SELECT count(*)
-- FROM pedidos
-- WHERE canal = "App";

-- Dos condiciones con AND y OR

SELECT count(*)
FROM pedidos
WHERE canal = 'App' AND estado = 'Cancelado' OR estado = 'Devuelto';

SELECT count(*)
FROM pedidos
WHERE canal = 'App' AND (estado = 'Cancelado' OR estado = 'Devuelto');


-- Una lista de valores con IN

SELECT count(*)
FROM pedidos
WHERE canal = 'App' AND estado IN ('Cancelado', 'Devuelto');


-- Fechas: el día 30 tiene horas

SELECT count(*)
FROM pedidos
WHERE fecha BETWEEN '2025-06-01' AND '2025-06-30';

SELECT count(*)
FROM pedidos
WHERE fecha >= '2025-06-01' AND fecha < '2025-07-01';


-- La respuesta para atención al cliente

SELECT pedido_id, fecha, canal, estado
FROM pedidos
WHERE canal = 'App'
  AND estado IN ('Cancelado', 'Devuelto')
  AND fecha >= '2025-06-01'
  AND fecha < '2025-07-01';

