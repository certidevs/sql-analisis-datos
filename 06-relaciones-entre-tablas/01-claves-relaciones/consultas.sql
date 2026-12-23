-- Claves y relaciones entre tablas
-- Curso SQL de CertiDevs.
--
-- El fichero crea las tablas desde los CSV de datos/ al principio (descárgalos
-- con uv run python datos/descargar.py), así que se ejecuta solo. Ejecútalo
-- desde la raíz del repositorio, con DuckDB instalado:
--
--     duckdb -batch < 06-relaciones-entre-tablas/01-claves-relaciones/consultas.sql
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


-- Seguir un pedido por las cinco tablas

SELECT * FROM pedidos WHERE pedido_id = 50027;

SELECT * FROM clientes WHERE cliente_id = 78;

SELECT * FROM lineas WHERE pedido_id = 50027;

SELECT * FROM productos WHERE producto_id IN (112, 114, 120);

SELECT * FROM opiniones WHERE pedido_id = 50027;


-- Comprobar las claves con SQL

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


-- El error típico: la ciudad no está en pedidos

-- La lección ejecuta esta consulta sabiendo que falla, para ver
-- el error. Aquí va comentada para que el fichero se ejecute entero:

-- SELECT pedido_id, ciudad FROM pedidos;

-- Declarar las claves en la base de datos
--
-- Ese apartado crea sus propias tablas, así que va en crear_claves.sql.

-- Cuando una relación es muchos a muchos

CREATE TABLE estudiantes (
    estudiante_id INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE cursos (
    curso_id INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE inscripciones (
    estudiante_id INT NOT NULL,
    curso_id INT NOT NULL,
    fecha_inscripcion DATE,
    PRIMARY KEY (estudiante_id, curso_id),
    FOREIGN KEY (estudiante_id) REFERENCES estudiantes(estudiante_id),
    FOREIGN KEY (curso_id) REFERENCES cursos(curso_id)
);

