# Chuleta del módulo 3: INSERT, UPDATE y DELETE

Cambiar datos. Todas las órdenes de esta chuleta se prueban sobre una copia,
porque borran y actualizan filas de verdad.

| Orden o pieza | Qué hace | Ejemplo |
|---|---|---|
| `INSERT INTO t (a, b) VALUES (1, 'x')` | Mete una fila | `INSERT INTO productos (producto_id, producto, categoria, precio, coste) VALUES (9101, 'Pértiga', 'Acampada', 39.9, 18.5);` |
| `INSERT INTO t VALUES (...)` | Todas las columnas, en su orden | `INSERT INTO clientes VALUES (9001, 'Ana', 'Soria', '2025-01-05', 'Web');` |
| `INSERT INTO t SELECT ...` | Copia filas de otra consulta | `INSERT INTO clientes SELECT cliente_id + 10000, nombre, ciudad, fecha_alta, captacion FROM clientes;` |
| `UPDATE t SET a = x WHERE c` | Cambia las filas que cumplen | `UPDATE productos SET precio = 39.9 WHERE producto_id = 9101;` |
| `UPDATE t SET a = a + 1 WHERE c` | Cambia con el valor que ya había | `UPDATE productos SET coste = coste + 1 WHERE producto_id = 9101;` |
| `DELETE FROM t WHERE c` | Borra las filas que cumplen | `DELETE FROM clientes WHERE cliente_id = 9001;` |
| `TRUNCATE t` | Vacía la tabla de golpe (DuckDB) | `CREATE TABLE copia AS FROM 'datos/clientes.csv'; TRUNCATE copia;` |
| `RETURNING *` | Devuelve las filas que ha cambiado la orden | `UPDATE productos SET precio = 39.9 WHERE producto_id = 9101 RETURNING producto, precio;` |
| `BEGIN`, `ROLLBACK` | Agrupa los cambios y los deshace | `BEGIN; DELETE FROM clientes WHERE cliente_id = 9001; ROLLBACK;` |

## Antes de ejecutar un UPDATE o un DELETE

1. Escribe el `WHERE` y compruébalo solo, con `SELECT count(*)`: ese es el
   número de filas que vas a cambiar.
2. Compara el número con el que esperabas. Si no cuadra, para.
3. Si la base lo permite, haz el cambio dentro de una transacción y, si el
   número no cuadra, deshazlo con `ROLLBACK`.

Sin `WHERE`, un `UPDATE` cambia toda la tabla y un `DELETE` la deja vacía.
