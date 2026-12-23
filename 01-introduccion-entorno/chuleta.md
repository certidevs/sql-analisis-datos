# Chuleta del módulo 1: introducción e instalación

Las primeras órdenes y las tablas de Brújula.

| Orden o pieza | Qué hace | Ejemplo |
|---|---|---|
| `SELECT columna, columnb` | Elige columnas de una tabla | `SELECT canal, importe FROM ventas LIMIT 5;` |
| `SELECT *` | Trae todas las columnas | `SELECT * FROM clientes LIMIT 5;` |
| `FROM tabla` | De dónde salen los datos | `SELECT * FROM pedidos LIMIT 5;` |
| `LIMIT n` | Solo las n primeras filas | `SELECT * FROM pedidos LIMIT 5;` |
| `count(*)` | Cuenta las filas | `SELECT count(*) FROM clientes;` |
| `-- comentario` | Texto que DuckDB ignora | `SELECT count(*) FROM clientes; -- cuántos hay` |
| `CREATE TABLE t AS FROM 'fichero.csv'` | Crea una tabla leyendo un CSV (DuckDB) | `CREATE TABLE clientes_copy AS FROM 'datos/clientes.csv';` |
| `DROP TABLE IF EXISTS t` | Borra la tabla si existe | `DROP TABLE IF EXISTS clientes_copy;` |
| `duckdb base.duckdb -ui` | Abre la base con la interfaz de DuckDB | |
| `duckdb -batch < consultas.sql` | Ejecuta un fichero de consultas | |
| `uv tool install duckdb-cli` | Instala el programa `duckdb` | |

## Las cinco tablas de Brújula

| Tabla | Fichero | Una fila es |
|---|---|---|
| `clientes` | `datos/clientes.csv` | Un cliente |
| `productos` | `datos/productos.csv` | Un producto del catálogo |
| `pedidos` | `datos/pedidos.csv` | Un pedido |
| `lineas` | `datos/lineas_pedido.csv` | Un producto dentro de un pedido |
| `opiniones` | `datos/opiniones.csv` | Una puntuación de un pedido |

La columna que une las tablas es un identificador: `cliente_id` une `pedidos`
con `clientes`, y `pedido_id` une `pedidos` con `lineas`.
