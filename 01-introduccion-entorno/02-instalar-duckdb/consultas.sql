-- Instalar DuckDB y cargar los datos
-- Curso SQL de CertiDevs.
--
-- El fichero crea sus tablas al principio, así que se ejecuta solo.
-- Ejecútalo desde la raíz del repositorio, con DuckDB instalado:
--     duckdb -batch < 01-introduccion-entorno/02-instalar-duckdb/consultas.sql
--
--     duckdb -batch < 01-introduccion-entorno/02-instalar-duckdb/consultas.sql
--
-- Los comentarios con texto son los apartados de la lección del curso.



-- Crear las cinco tablas

CREATE TABLE clientes AS FROM 'datos/clientes.csv';

CREATE TABLE productos AS FROM 'datos/productos.csv';

CREATE TABLE pedidos AS FROM 'datos/pedidos.csv';

CREATE TABLE lineas AS FROM 'datos/lineas_pedido.csv';

CREATE TABLE opiniones AS FROM 'datos/opiniones.csv';


-- Comprobar que no falta nada

SELECT count(*) FROM clientes;

SELECT count(*) FROM pedidos;

-- La lección ejecuta esta consulta sabiendo que falla, para ver
-- el error. Aquí va comentada para que el fichero se ejecute entero:

-- CREATE TABLE clientes AS FROM 'datos/clientes.csv';
