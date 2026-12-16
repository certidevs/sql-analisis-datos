# Chuleta del módulo 4: unir tablas

Joins, aliases y unión de resultados.

| Pieza | Qué hace | Ejemplo |
|---|---|---|
| `JOIN ... ON a = b` | Une donde la clave coincide (igual que `INNER JOIN`) | `FROM lineas JOIN pedidos ON pedidos.pedido_id = lineas.pedido_id` |
| `INNER JOIN` | Solo las filas con pareja en las dos tablas | |
| `LEFT JOIN` | Todas las de la izquierda; si falta la derecha, `NULL` | `FROM clientes LEFT JOIN pedidos ON ...` |
| `LEFT JOIN ... WHERE b.clave IS NULL` | Las filas de la izquierda sin pareja | clientes sin pedidos |
| `FROM tabla AS alias` | Nombre corto para la tabla | `FROM pedidos AS p JOIN lineas AS l ON ...` |
| `alias.columna` | Columna de cada tabla | `p.estado = 'Entregado'` |
| `UNION ALL` | Apila resultados, conserva repetidas | |
| `UNION` | Apila y quita las filas repetidas | |
| `count(DISTINCT clave)` | Cuenta entidades, no filas unidas | `count(DISTINCT p.pedido_id)` |

## Por qué se duplican los totales

Un pedido con tres productos ocupa tres filas en `lineas`. Si sumas
`lineas.precio` unido a `pedidos`, cada pedido cuenta sus filas: el total
sigue siendo el correcto si sumas por línea. Pero si unes dos tablas que ambas
se multiplican (por ejemplo `lineas` con `opiniones`), las filas se multiplican
entre sí y los importes salen de más. Antes de fiarte de un total con join:

1. Cuenta las filas antes y después del join.
2. Suma la misma columna por las dos vías y compara.
3. Si sobran filas, cuenta `DISTINCT` o agrupa antes de unir.

## Las columnas que unen

| Unión | Columna |
|---|---|
| `pedidos` con `clientes` | `cliente_id` |
| `pedidos` con `lineas` | `pedido_id` |
| `lineas` con `productos` | `producto_id` |
| `pedidos` con `opiniones` | `pedido_id` |