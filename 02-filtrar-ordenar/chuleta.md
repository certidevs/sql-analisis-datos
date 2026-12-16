# Chuleta del módulo 2: filtrar y ordenar

Condiciones para el `WHERE`, búsquedas de texto y orden.

| Pieza | Qué hace | Ejemplo |
|---|---|---|
| `=`, `<>`, `>`, `<`, `>=`, `<=` | Compara valores | `WHERE estado = 'Entregado'` |
| `AND`, `OR`, `NOT` | Combina condiciones | `WHERE canal = 'App' AND estado = 'Cancelado'` |
| `BETWEEN a AND b` | Rango cerrado, incluido | `WHERE precio BETWEEN 10 AND 50` |
| `IN ('a', 'b')` | El valor está en la lista | `WHERE canal IN ('App', 'Web')` |
| `LIKE 'A%'` | Empieza por A, sin distinguir mayúsculas con `ILIKE` | `WHERE nombre LIKE 'A%'` |
| `LIKE '%trea%'` | Contiene "trea" | `WHERE producto LIKE '%trea%'` |
| `ILIKE` | Como `LIKE`, pero sin distinguir mayúsculas | `WHERE ciudad ILIKE '%a%'` |
| `_` dentro de `LIKE` | Exactamente un carácter | `LIKE 'A_ne'` |
| `IS NULL`, `IS NOT NULL` | El valor falta o no falta | `WHERE fecha_alta IS NULL` |
| `ORDER BY columna` | Ordena, de menor a mayor (`ASC` es lo mismo) | `ORDER BY importe` |
| `ORDER BY columna DESC` | De mayor a menor | `ORDER BY importe DESC` |
| `ORDER BY a, b` | Ordena por a y, a igualdad, por b | `ORDER BY canal, importe DESC` |
| `LIMIT n` | Solo las n primeras filas del orden | `ORDER BY importe DESC LIMIT 3` |

## Los NULL

- `NULL` es "el dato falta", no es un cero ni un texto vacío.
- Comparar con `NULL` con `=` no funciona: se usa `IS NULL` o `IS NOT NULL`.
- `sum`, `avg`, `count(columna)` e `max`, `min` ignoran los `NULL`; `count(*)`
  los cuenta como filas.