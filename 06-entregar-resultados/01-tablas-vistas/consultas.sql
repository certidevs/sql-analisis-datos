-- Guardar una consulta como vista o tabla: entregar-resultados
-- Curso SQL para análisis de datos (CertiDevs).
--
-- En el curso las tablas se crean una sola vez en la lección "Instalar DuckDB".
-- Aquí se crean al principio del fichero desde los CSV de datos/ (descárgalos
-- con uv run python datos/descargar.py), para que este fichero se pueda ejecutar
-- solo. Ejecútalo desde la raíz del repositorio:
--
--     duckdb -batch < 06-entregar-resultados/01-tablas-vistas/consultas.sql
--
-- En el curso las consultas se escriben en consultas.sql dentro de la carpeta
-- brujula, con la base brujula.duckdb abierta en la interfaz de DuckDB.

CREATE OR REPLACE TABLE clientes AS FROM 'datos/clientes.csv';
CREATE OR REPLACE TABLE productos AS FROM 'datos/productos.csv';
CREATE OR REPLACE TABLE pedidos AS FROM 'datos/pedidos.csv';
CREATE OR REPLACE TABLE lineas AS FROM 'datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE opiniones AS FROM 'datos/opiniones.csv';
CREATE OR REPLACE TABLE ventas AS FROM 'datos/ventas.csv';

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

SELECT
    p.estado,
    count(*) AS lineas,
    round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS importe
FROM pedidos AS p
JOIN lineas AS l ON l.pedido_id = p.pedido_id
GROUP BY p.estado
ORDER BY p.estado;

CREATE TABLE ventas_entregadas_foto AS
SELECT * FROM ventas_entregadas;

INSERT INTO pedidos VALUES (99999, 1, '2025-12-31 18:00', 'Web', 'Entregado');

INSERT INTO lineas VALUES (99999, 99999, 101, 2, 129.9, 0.0);

SELECT
    (SELECT count(*) FROM ventas_entregadas) AS en_la_vista,
    (SELECT count(*) FROM ventas_entregadas_foto) AS en_la_tabla;

DELETE FROM lineas WHERE pedido_id = 99999;

DELETE FROM pedidos WHERE pedido_id = 99999;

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

CREATE TABLE resumen_mensual (
    mes DATE PRIMARY KEY,
    pedidos INTEGER NOT NULL CHECK (pedidos >= 0),
    importe DECIMAL(12, 2) NOT NULL
);

-- La lección ejecuta esta consulta a propósito sabiendo que falla,
-- para ver el error. Aquí va comentada para que el fichero se ejecute
-- entero:
-- INSERT INTO resumen_mensual VALUES ('2025-12-01', -5, 1000);
