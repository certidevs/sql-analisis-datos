-- Tal cual se usa en la lección del curso, con Docker y psql.
-- Requiere el contenedor brujula-pg con la carpeta del proyecto en /brujula.
CREATE TABLE pedidos (
    pedido_id integer PRIMARY KEY,
    cliente_id integer,
    fecha timestamp,
    canal text,
    estado text
);

CREATE TABLE lineas (
    linea_id integer PRIMARY KEY,
    pedido_id integer,
    producto_id integer,
    unidades integer,
    precio numeric(10, 2),
    descuento numeric(4, 2)
);

\copy pedidos FROM '/brujula/datos/pedidos.csv' WITH (FORMAT csv, HEADER)
\copy lineas FROM '/brujula/datos/lineas_pedido.csv' WITH (FORMAT csv, HEADER)
