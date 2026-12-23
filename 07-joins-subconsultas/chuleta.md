# Chuleta del módulo 7: JOIN y subconsultas

Unir tablas, apilar resultados y meter una consulta dentro de otra.

| Pieza | Qué hace | Ejemplo |
|---|---|---|
| `JOIN ... ON a = b` | Une donde la clave coincide (igual que `INNER JOIN`) | `SELECT count(*) FROM lineas JOIN pedidos ON pedidos.pedido_id = lineas.pedido_id;` |
| `INNER JOIN` | Solo las filas con pareja en las dos tablas | `SELECT count(*) FROM lineas INNER JOIN pedidos ON pedidos.pedido_id = lineas.pedido_id;` |
| `LEFT JOIN` | Todas las de la izquierda; si falta la derecha, `NULL` | `SELECT count(*) FROM clientes LEFT JOIN pedidos ON pedidos.cliente_id = clientes.cliente_id;` |
| `LEFT JOIN ... WHERE b.clave IS NULL` | Las filas de la izquierda sin pareja | `SELECT count(*) FROM clientes LEFT JOIN pedidos ON pedidos.cliente_id = clientes.cliente_id WHERE pedidos.pedido_id IS NULL;` |
| `RIGHT JOIN` | Conserva la tabla de la derecha | `SELECT count(*) FROM pedidos RIGHT JOIN clientes ON pedidos.cliente_id = clientes.cliente_id;` |
| `FULL JOIN` | Conserva las dos tablas | `SELECT count(*) FROM pedidos FULL JOIN clientes ON pedidos.cliente_id = clientes.cliente_id;` |
| `CROSS JOIN` | El producto cartesiano, sin condición | `SELECT count(*) FROM clientes CROSS JOIN (SELECT 1 AS n);` |
| `FROM tabla AS alias` | Nombre corto para la tabla | `SELECT count(*) FROM pedidos AS p JOIN lineas AS l ON l.pedido_id = p.pedido_id;` |
| `alias.columna` | Columna de cada tabla | `SELECT count(*) FROM pedidos AS p WHERE p.estado = 'Entregado';` |
| `UNION ALL` | Apila resultados, conserva repetidas | `SELECT pedido_id FROM pedidos UNION ALL SELECT pedido_id FROM lineas;` |
| `UNION` | Apila y quita las filas repetidas | `SELECT canal FROM pedidos UNION SELECT ciudad FROM clientes;` |
| `count(DISTINCT clave)` | Cuenta entidades, no filas unidas | `SELECT count(DISTINCT p.pedido_id) FROM pedidos AS p JOIN lineas AS l ON l.pedido_id = p.pedido_id;` |
| `WHERE x IN (SELECT ...)` | Filtra con una lista | `SELECT count(*) FROM productos WHERE categoria IN (SELECT DISTINCT categoria FROM productos WHERE precio > 100);` |
| `FROM (SELECT ...) AS t` | Una consulta como tabla | `SELECT count(*) FROM (SELECT pedido_id FROM pedidos GROUP BY pedido_id) AS t;` |
| `EXISTS (SELECT ...)` | Hay al menos una fila | `SELECT count(*) FROM clientes c WHERE NOT EXISTS (SELECT 1 FROM pedidos p WHERE p.cliente_id = c.cliente_id);` |
| `> ANY (SELECT ...)` | Supera al menos un valor de la lista | `SELECT count(*) FROM productos WHERE precio > ANY (SELECT precio FROM productos WHERE categoria = 'Calzado');` |

## Por qué se duplican los totales

Un pedido con tres productos ocupa tres filas en `lineas`. Si sumas
`lineas.precio` unido a `pedidos`, cada pedido cuenta sus filas: el total
sigue siendo el correcto si sumas por línea. Pero si unes dos tablas que ambas
se multiplican (por ejemplo `lineas` con `opiniones`), las filas se multiplican
entre sí y los importes salen de más. Antes de fiarte de un total con join:

1. Cuenta las filas antes y después del join.
2. Suma la misma columna por las dos vías y compara.
3. Si sobran filas, cuenta `DISTINCT` o agrupa antes de unir.
