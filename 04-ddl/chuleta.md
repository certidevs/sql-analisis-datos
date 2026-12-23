# Chuleta del módulo 4: DDL, crear y borrar tablas

Definir estructuras. Las órdenes de esta chuleta crean y borran tablas, así
que se prueban sobre tablas de prueba.

| Orden o pieza | Qué hace | Ejemplo |
|---|---|---|
| `CREATE TABLE t (...)` | Crea una tabla con sus columnas | `CREATE TABLE demo (id INTEGER PRIMARY KEY, nombre VARCHAR(50));` |
| `CREATE TABLE t AS SELECT ...` | Crea una tabla con el resultado de una consulta | `CREATE TABLE demo_clientes AS SELECT cliente_id, ciudad FROM clientes;` |
| `PRIMARY KEY` | Identifica cada fila y no admite repetidas | `CREATE TABLE demo_clave (id INTEGER PRIMARY KEY);` |
| `NOT NULL` | La columna no puede quedar vacía | `CREATE TABLE demo_nulo (nombre VARCHAR(50) NOT NULL);` |
| `UNIQUE` | El valor no se repite en la tabla | `CREATE TABLE demo_unico (codigo VARCHAR(20) UNIQUE);` |
| `CHECK (condición)` | Acepta solo las filas que cumplen | `CREATE TABLE demo_control (precio DECIMAL(10,2) CHECK (precio > 0));` |
| `DEFAULT valor` | Valor cuando la fila no lo trae | `CREATE TABLE demo_default (stock INTEGER DEFAULT 0);` |
| `FOREIGN KEY (a) REFERENCES t(b)` | El valor debe existir en otra tabla | `CREATE TABLE demo_padre (producto_id INTEGER PRIMARY KEY); CREATE TABLE demo_ajena (producto_id INTEGER REFERENCES demo_padre(producto_id));` |
| `ALTER TABLE t ADD COLUMN c tipo` | Añade una columna | `ALTER TABLE demo ADD COLUMN stock INTEGER;` |
| `ALTER TABLE t DROP COLUMN c` | Quita una columna | `ALTER TABLE demo DROP COLUMN stock;` |
| `ALTER TABLE t RENAME TO otro` | Renombra la tabla | `ALTER TABLE demo RENAME TO demo_vieja;` |
| `DROP TABLE t` | Borra la tabla y sus datos | `DROP TABLE demo_vieja;` |
| `DROP TABLE IF EXISTS t` | La borra solo si existe | `DROP TABLE IF EXISTS demo_vieja;` |
| `information_schema.columns` | Las columnas de las tablas | `SELECT column_name FROM information_schema.columns WHERE table_name = 'demo_vieja';` |

## Los tipos que más se usan

| Tipo | Para qué |
|---|---|
| `INTEGER`, `BIGINT` | Conteos y identificadores |
| `DECIMAL(10, 2)` | Importes: no redondea como un `float` |
| `VARCHAR(n)`, `TEXT` | Textos |
| `DATE`, `TIMESTAMP` | Días y instantes |
| `BOOLEAN` | Verdadero, falso o vacío |

## El orden al cambiar una tabla

1. Añade la columna con `DEFAULT`, o admite `NULL` un rato.
2. Carga los datos que hacen falta.
3. Pon después `NOT NULL` y la restricción, cuando la tabla ya está llena.
