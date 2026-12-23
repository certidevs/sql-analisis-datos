-- Guardar una consulta como vista o tabla
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 08-sintaxis-avanzada/01-vistas/consultas.sql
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


-- Escribir la definición una vez

CREATE VIEW ventas_entregadas AS
SELECT
    p.pedido_id,
    p.fecha,
    p.canal,
    l.producto_id,
    l.unidades * l.precio * (1 - l.descuento) AS importe,
    l.unidades * (l.precio * (1 - l.descuento) - pr.coste) AS margen
FROM pedidos AS p
JOIN lineas AS l ON l.pedido_id = p.pedido_id
JOIN productos AS pr ON pr.producto_id = l.producto_id
WHERE p.estado = 'Entregado';

SELECT
    count(*) AS lineas,
    round(sum(importe), 2) AS importe,
    round(sum(margen), 2) AS margen
FROM ventas_entregadas;


-- El error de sumar sin filtrar

SELECT
    p.estado,
    count(*) AS lineas,
    round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS importe
FROM pedidos AS p
JOIN lineas AS l ON l.pedido_id = p.pedido_id
GROUP BY p.estado
ORDER BY p.estado;


-- La tabla es una foto

CREATE TABLE ventas_entregadas_foto AS
SELECT * FROM ventas_entregadas;

INSERT INTO pedidos VALUES (99999, 1, '2025-12-31 18:00', 'Web', 'Entregado');

INSERT INTO lineas VALUES (99999, 99999, 101, 2, 129.9, 0.0);

SELECT
    (SELECT count(*) FROM ventas_entregadas) AS en_la_vista,
    (SELECT count(*) FROM ventas_entregadas_foto) AS en_la_tabla;

DELETE FROM lineas WHERE pedido_id = 99999;

DELETE FROM pedidos WHERE pedido_id = 99999;


-- Cambiar la definición sin borrarla

CREATE OR REPLACE VIEW ventas_entregadas AS
SELECT
    p.pedido_id,
    p.fecha,
    p.canal,
    pr.categoria,
    l.producto_id,
    l.unidades * l.precio * (1 - l.descuento) AS importe,
    l.unidades * (l.precio * (1 - l.descuento) - pr.coste) AS margen
FROM pedidos AS p
JOIN lineas AS l ON l.pedido_id = p.pedido_id
JOIN productos AS pr ON pr.producto_id = l.producto_id
WHERE p.estado = 'Entregado';

DESCRIBE ventas_entregadas;


-- Una tabla con reglas

CREATE TABLE resumen_mensual (
    mes DATE PRIMARY KEY,
    pedidos INTEGER NOT NULL CHECK (pedidos >= 0),
    importe DECIMAL(12, 2) NOT NULL
);

-- La lección ejecuta esta consulta sabiendo que falla, para ver
-- el error. Aquí va comentada para que el fichero se ejecute entero:

-- INSERT INTO resumen_mensual VALUES ('2025-12-01', -5, 1000);

-- Escribir a través de una vista, con cuidado
--
-- DuckDB todavía no admite WITH CHECK OPTION al crear una vista, así que la
-- consulta va comentada. En PostgreSQL y en MySQL sí funciona.

-- CREATE VIEW pedidos_web AS
-- SELECT pedido_id, cliente_id, fecha, canal, estado
-- FROM pedidos
-- WHERE canal = 'Web'
-- WITH CHECK OPTION;

