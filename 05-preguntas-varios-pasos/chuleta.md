# Chuleta del módulo 5: preguntas de varios pasos

Subconsultas, CTE y funciones de ventana.

| Pieza | Qué hace | Ejemplo |
|---|---|---|
| `(SELECT ...)` dentro de `WHERE` | Compara con una cifra calculada | `WHERE precio > (SELECT avg(precio) FROM productos)` |
| `IN (SELECT ...)` | El valor está en la lista que devuelve | `WHERE cliente_id IN (SELECT cliente_id FROM pedidos)` |
| `WITH paso AS (SELECT ...)` | Consulta con nombre, por pasos | `WITH totales AS (SELECT ...)` |
| `row_number() OVER (...)` | Numera las filas del grupo, sin empates | |
| `rank() OVER (...)` | Numera con empates, salta posiciones | |
| `dense_rank() OVER (...)` | Numera con empates, sin saltar posiciones | |
| `PARTITION BY columna` | El grupo sobre el que actúa la ventana | `OVER (PARTITION BY categoria ORDER BY total DESC)` |
| `ORDER BY` dentro de `OVER` | El orden del ranking o de la acumulada | |
| `lag(columna) OVER (ORDER BY x)` | El valor de la fila anterior | `lag(importe) OVER (ORDER BY mes)` |
| `lead(columna) OVER (ORDER BY x)` | El valor de la fila siguiente | |
| `sum(columna) OVER (ORDER BY x)` | Acumulada | |
| `ROWS BETWEEN 2 PRECEDING AND CURRENT ROW` | Ventana móvil de tres filas | media móvil |
| `QUALIFY condición` | Filtra el resultado de la ventana (DuckDB) | `QUALIFY row_number() OVER (...) = 1` |

## El patrón del ranking

```sql
WITH por_producto AS (
    SELECT categoria, producto, sum(importe) AS total
    FROM ventas
    GROUP BY categoria, producto
),
rankeada AS (
    SELECT categoria, producto, total,
        row_number() OVER (PARTITION BY categoria ORDER BY total DESC) AS puesto
    FROM por_producto
)
SELECT categoria, producto, total
FROM rankeada
WHERE puesto <= 3;
```

La ventana se calcula fila a fila; el `WHERE` de fuera la filtra después.
`QUALIFY` hace las dos cosas en una línea, pero solo en DuckDB: en PostgreSQL
y SQL Server hay que usar el CTE con el `WHERE` de fuera.