# Chuleta del módulo 1: tu primera consulta

Las órdenes de DuckDB y las primeras piezas de una consulta.

| Orden o pieza | Qué hace | Ejemplo |
|---|---|---|
| `SELECT columna, columnb` | Elige columnas de una tabla | `SELECT canal, importe FROM ventas;` |
| `SELECT *` | Trae todas las columnas | `SELECT * FROM clientes;` |
| `FROM tabla` | De dónde salen los datos | `FROM pedidos;` |
| `LIMIT n` | Solo las n primeras filas | `SELECT * FROM pedidos LIMIT 5;` |
| `count(*)` | Cuenta las filas | `SELECT count(*) FROM clientes;` |
| `-- comentario` | Texto que DuckDB ignora | `-- ventas por canal` |
| `CREATE TABLE t AS FROM 'fichero.csv'` | Crea una tabla leyendo un CSV (DuckDB) | `CREATE TABLE clientes AS FROM 'datos/clientes.csv';` |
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

La columna que une las tablas es un identificador: `cliente_id` une
`pedidos` con `clientes`, y `pedido_id` une `pedidos` con `lineas`.