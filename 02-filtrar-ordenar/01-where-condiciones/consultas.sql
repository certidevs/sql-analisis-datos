-- Filtrar filas con WHERE: filtrar-ordenar
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 02-filtrar-ordenar/01-where-condiciones/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

SELECT count(*)
FROM pedidos;

SELECT count(*)
FROM pedidos
WHERE canal = 'App';

-- La lección ejecuta esta consulta a propósito sabiendo que falla,
-- para ver el error. Aquí va comentada para que el fichero se ejecute
-- entero:
-- SELECT count(*)
-- FROM pedidos
-- WHERE canal = "App";

SELECT count(*)
FROM pedidos
WHERE canal = 'App' AND estado = 'Cancelado' OR estado = 'Devuelto';

SELECT count(*)
FROM pedidos
WHERE canal = 'App' AND (estado = 'Cancelado' OR estado = 'Devuelto');

SELECT count(*)
FROM pedidos
WHERE canal = 'App' AND estado IN ('Cancelado', 'Devuelto');

SELECT count(*)
FROM pedidos
WHERE fecha BETWEEN '2025-06-01' AND '2025-06-30';

SELECT count(*)
FROM pedidos
WHERE fecha >= '2025-06-01' AND fecha < '2025-07-01';

SELECT pedido_id, fecha, canal, estado
FROM pedidos
WHERE canal = 'App'
  AND estado IN ('Cancelado', 'Devuelto')
  AND fecha >= '2025-06-01'
  AND fecha < '2025-07-01';
