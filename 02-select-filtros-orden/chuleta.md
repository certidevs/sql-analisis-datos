# Chuleta del módulo 2: SELECT, filtros y clasificación

Condiciones para el `WHERE`, búsquedas de texto y orden.

| Pieza | Qué hace | Ejemplo |
|---|---|---|
| `=`, `<>`, `>`, `<`, `>=`, `<=` | Compara valores | `SELECT count(*) FROM pedidos WHERE estado = 'Entregado';` |
| `AND`, `OR`, `NOT` | Combina condiciones | `SELECT count(*) FROM pedidos WHERE canal = 'App' AND estado = 'Cancelado';` |
| `BETWEEN a AND b` | Rango cerrado, incluido | `SELECT count(*) FROM productos WHERE precio BETWEEN 10 AND 50;` |
| `IN ('a', 'b')` | El valor está en la lista | `SELECT count(*) FROM pedidos WHERE canal IN ('App', 'Web');` |
| `LIKE 'A%'` | Empieza por A | `SELECT count(*) FROM clientes WHERE nombre LIKE 'A%';` |
| `LIKE '%trea%'` | Contiene "trea" | `SELECT count(*) FROM productos WHERE producto LIKE '%trea%';` |
| `ILIKE` | Como `LIKE`, pero sin distinguir mayúsculas | `SELECT count(*) FROM clientes WHERE ciudad ILIKE '%a%';` |
| `_` dentro de `LIKE` | Exactamente un carácter | `SELECT count(*) FROM productos WHERE producto LIKE '%a_ne%';` |
| `IS NULL`, `IS NOT NULL` | El valor falta o no falta | `SELECT count(*) FROM clientes WHERE fecha_alta IS NULL;` |
| `COALESCE(a, b)` | Devuelve el primer valor que no falta | `SELECT coalesce(ciudad, 'sin ciudad') FROM clientes LIMIT 3;` |
| `ORDER BY columna` | Ordena, de menor a mayor (`ASC` es lo mismo) | `SELECT precio FROM productos ORDER BY precio;` |
| `ORDER BY columna DESC` | De mayor a menor | `SELECT precio FROM productos ORDER BY precio DESC LIMIT 3;` |
| `ORDER BY a, b` | Ordena por a y, a igualdad, por b | `SELECT categoria, producto, precio FROM productos ORDER BY categoria, precio DESC;` |
| `LIMIT n OFFSET m` | Salta m filas y coge las n siguientes | `SELECT producto FROM productos ORDER BY precio DESC LIMIT 3 OFFSET 2;` |
| `DISTINCT` | Quita las filas repetidas | `SELECT DISTINCT canal FROM pedidos;` |
| `strip_accents(texto)` | Quita las tildes (DuckDB) | `SELECT strip_accents('Café');` |

## Los NULL

- `NULL` es "el dato falta", no es un cero ni un texto vacío.
- Comparar con `NULL` con `=` no funciona: se usa `IS NULL` o `IS NOT NULL`.
- `sum`, `avg`, `count(columna)`, `max` y `min` ignoran los `NULL`; `count(*)`
  los cuenta como filas.
