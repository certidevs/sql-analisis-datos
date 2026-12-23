-- Declarar las claves en la base de datos
-- Curso SQL de CertiDevs.
--
-- Este fichero va aparte porque crea sus propias tablas clientes y pedidos,
-- con los mismos nombres que las de Brújula, y así no pisa las que crea
-- consultas.sql. No lee los datos de datos/: se ejecuta solo, con DuckDB:
--
--     duckdb -batch < 06-relaciones-entre-tablas/01-claves-relaciones/crear_claves.sql

-- Declarar las claves en la base de datos

CREATE TABLE clientes (
    cliente_id INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ciudad VARCHAR(100)
);

CREATE TABLE pedidos (
    pedido_id INT PRIMARY KEY,
    cliente_id INT NOT NULL,
    fecha DATE,
    FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id)
);

CREATE INDEX idx_pedidos_cliente ON pedidos(cliente_id);

-- DuckDB no admite añadir una clave foránea con ALTER TABLE; la consulta va
-- comentada. En PostgreSQL y en MySQL sí funciona:
-- ALTER TABLE pedidos
-- ADD CONSTRAINT fk_pedidos_clientes FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id);
