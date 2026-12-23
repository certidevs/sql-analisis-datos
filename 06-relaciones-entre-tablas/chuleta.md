# Chuleta del módulo 6: relaciones entre tablas

Claves, tipos de relación y cómo se declaran.

| Pieza | Qué hace | Ejemplo |
|---|---|---|
| `PRIMARY KEY` | Identifica cada fila de la tabla | `SELECT count(DISTINCT cliente_id) FROM clientes;` |
| `FOREIGN KEY (a) REFERENCES t(b)` | El valor debe existir en la otra tabla | `SELECT count(*) FROM pedidos WHERE cliente_id NOT IN (SELECT cliente_id FROM clientes);` |
| `CREATE INDEX idx ON t(col)` | Acelera las búsquedas por esa columna | `CREATE INDEX idx_demo ON pedidos(pedido_id);` |
| 1:1 | La columna ajena es `UNIQUE` | `SELECT count(*) FROM opiniones;` |
| 1:N | La columna ajena se repite en el lado "muchos" | `SELECT pedido_id, count(*) FROM lineas GROUP BY pedido_id ORDER BY count(*) DESC LIMIT 3;` |
| N:M | Una tabla intermedia con las dos claves | `SELECT count(*) FROM (SELECT DISTINCT pedido_id, producto_id FROM lineas);` |
| `ON DELETE CASCADE` | Al borrar el padre, borra los hijos | `SELECT count(*) FROM pedidos;` |

## Comprobar una relación antes de fiarte de ella

```sql
-- Las filas de la columna ajena que no existen en la otra tabla: deben ser cero.
SELECT count(*)
FROM pedidos AS p
WHERE p.cliente_id NOT IN (SELECT cliente_id FROM clientes);

-- Una fila por entidad: el número de filas debe ser el mismo que el de la tabla.
SELECT count(*) AS filas, count(DISTINCT pedido_id) AS pedidos FROM lineas;
```

## Elegir la forma

- Un producto dentro de un pedido: la columna `producto_id` va en `lineas`.
- Un pedido con una valoración: la columna `pedido_id` va en `opiniones` y es
  `UNIQUE`, así cada pedido tiene como mucho una.
- Muchos productos por pedido y muchos pedidos por producto: tabla intermedia
  con las dos claves, y las dos juntas como clave primaria.
